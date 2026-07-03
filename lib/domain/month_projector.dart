import '../core/cycle.dart';
import '../core/money.dart';
import 'invoice_calculator.dart';
import 'models/credit_card.dart';
import 'models/recurring_template.dart';
import 'models/transaction.dart';
import 'recurring_generator.dart';

/// Orçamento projetado de um ciclo — derivado sob demanda, nunca persistido.
class CycleBudget {
  final YearMonth cycle;
  final Money income;

  /// O número-herói: renda − meus gastos − poupança. **Ignora** a-receber
  /// (dinheiro de terceiros que volta não distorce o orçamento).
  final Money spendable;

  /// Gastos do usuário (`personId == self`), excluindo poupança.
  /// Invariante: `fixedSpending + dailySpending == selfSpending`.
  final Money selfSpending;

  /// Gastos fixos/recorrentes do usuário (recorrentes de conta e cartão) +
  /// parcelas em aberto (compra parcelada é compromisso enquanto dura).
  /// Comparado com o teto `salário × fixedCapPct` — é ele que limita quanto
  /// dá pra parcelar.
  final Money fixedSpending;

  /// Gastos avulsos do usuário (lançamentos à vista, não-recorrentes).
  /// Comparado com a meta `salário × dailyTargetPct`.
  final Money dailySpending;

  /// Aportes de poupança do ciclo (recorrentes isSavings + avulsos isSavings).
  final Money savings;

  /// Subconjunto de [savings] que conta pra meta de patrimônio
  /// (`savingsCountsToGoal`). Base do saldo acumulado do pote.
  final Money goalSavings;

  /// Pagamentos feitos com a reserva de emergência neste ciclo. Abatem o pote
  /// (saldo guardado), nunca o "posso gastar" do mês nem as faturas.
  final Money reserveWithdrawals;

  /// Fatura de cada cartão no ciclo (todas as pessoas — pra pagar o banco).
  final List<Invoice> invoices;

  /// Recorrentes do ciclo (contas a pagar), ordenadas por vencimento.
  final List<RecurringInstance> recurring;

  /// Quanto "libera" depois deste ciclo: últimas parcelas + financiamentos
  /// que terminam aqui (só os do usuário — visão de futuro).
  final Money endingReleases;

  const CycleBudget({
    required this.cycle,
    required this.income,
    required this.spendable,
    required this.selfSpending,
    required this.fixedSpending,
    required this.dailySpending,
    required this.savings,
    required this.goalSavings,
    required this.reserveWithdrawals,
    required this.invoices,
    required this.recurring,
    required this.endingReleases,
  });
}

/// Compõe os módulos puros num orçamento de ciclo:
/// - faturas por cartão via [calculateInvoice] (somam TODAS as pessoas);
/// - `spendable` usa SÓ lançamentos do usuário — cartão 100% de terceiro
///   (Cartão PJ/Ana) não toca o orçamento;
/// - recorrentes do ciclo via [generateRecurring];
/// - poupança (recorrente ou avulsa) abate em bucket próprio.
/// Lógica pura, sem I/O.
CycleBudget projectCycle({
  required YearMonth cycle,
  required Money income,
  required List<CreditCard> cards,
  required List<Transaction> transactions,
  required List<RecurringTemplate> recurringTemplates,
  required Map<int, Money> recurringOverrides,
  required Map<int, Money> invoiceOverrides, // cardId -> total manual
  required int payday,
  required int selfPersonId,
}) {
  // Faturas de todos os cartões no ciclo (já incluem recorrentes de cartão
  // como cobranças sintéticas — Spotify no Mercado Pago etc).
  final invoices = [
    for (final card in cards)
      calculateInvoice(
        card: card,
        cycle: cycle,
        transactions: transactions,
        payday: payday,
        recurringTemplates: recurringTemplates,
        recurringOverrides: recurringOverrides,
        override: invoiceOverrides[card.id],
      ),
  ];

  // Todas as instâncias do ciclo (pra cálculo de "ending"); a lista exposta
  // de contas a pagar fica só com as de CONTA — as de cartão vivem dentro
  // da fatura (decisão: você não paga o Spotify, paga a fatura).
  final allInstances = generateRecurring(
    cycle: cycle,
    templates: recurringTemplates,
    overrides: recurringOverrides,
    payday: payday,
  );
  final recurring = allInstances
      .where((i) => i.template.sourceType == SourceType.account)
      .toList()
    ..sort((a, b) => a.dueDate.compareTo(b.dueDate));

  // ---- Buckets do usuário ----
  // Fixo = recorrente (conta OU cartão) + PARCELA em aberto (count > 1).
  // Dia-a-dia = compra à vista (count == 1). Cobranças sintéticas de
  // recorrente no cartão têm id negativo (ver invoice_calculator) -> fixo.
  // Parcela é compromisso enquanto dura -> ocupa o teto de fixos nos ciclos
  // que ela cobre; o teto governa quanto dá pra parcelar.
  var fixedSpending = const Money(0);
  var dailySpending = const Money(0);
  var savings = const Money(0);
  var goalSavings = const Money(0);
  var reserveWithdrawals = const Money(0);
  var endingReleases = const Money(0);

  // Parcelas de cartão do usuário neste ciclo (vêm das faturas).
  for (final invoice in invoices) {
    for (final entry in invoice.entries) {
      final tx = entry.transaction;
      if (tx.personId != selfPersonId) continue;
      if (tx.isSavings) {
        savings += entry.amount;
        if (tx.savingsCountsToGoal) goalSavings += entry.amount;
      } else if (tx.id < 0) {
        fixedSpending += entry.amount; // recorrente sintético
      } else if (tx.installmentCount > 1) {
        fixedSpending += entry.amount; // parcela em aberto = compromisso fixo
      } else {
        dailySpending += entry.amount; // compra à vista
      }
      // última parcela de um parcelamento -> libera no próximo ciclo
      if (tx.installmentCount > 1 &&
          entry.installmentNumber == tx.installmentCount) {
        endingReleases += entry.amount;
      }
    }
  }

  // Lançamentos em conta do usuário cujo ciclo (pela data) é este — avulsos.
  for (final tx in transactions) {
    if (tx.sourceType != SourceType.account) continue;
    if (tx.personId != selfPersonId) continue;
    if (cycleForDueDate(tx.date, payday: payday) != cycle) continue;
    if (tx.isSavings) {
      savings += tx.amount;
      if (tx.savingsCountsToGoal) goalSavings += tx.amount;
    } else {
      dailySpending += tx.amount;
    }
  }

  // Saques da reserva de emergência: abatem o pote, fora do orçamento do mês
  // (não entram em gastos, poupança nem faturas). Ciclo pela data.
  // Saque de reserva EXTERNA (savingsCountsToGoal=false) é só registro: o
  // dinheiro veio de uma reserva que não está no app, então não abate o pote
  // nem entra em nenhum bucket.
  for (final tx in transactions) {
    if (tx.sourceType != SourceType.reserve) continue;
    if (tx.personId != selfPersonId) continue;
    if (!tx.savingsCountsToGoal) continue;
    if (cycleForDueDate(tx.date, payday: payday) != cycle) continue;
    reserveWithdrawals += tx.amount;
  }

  // Recorrentes do usuário em CONTA (as de cartão já entraram pelos
  // entries das faturas — contar de novo dobraria) — fixo.
  for (final instance in recurring) {
    if (instance.template.personId != selfPersonId) continue;
    if (instance.template.isSavings) {
      savings += instance.amount;
      if (instance.template.savingsCountsToGoal) goalSavings += instance.amount;
    } else {
      fixedSpending += instance.amount;
    }
  }

  final selfSpending = fixedSpending + dailySpending;

  // "Libera": qualquer recorrente do usuário (conta OU cartão) que termina
  // neste ciclo. Cobranças sintéticas têm installmentCount=1, então não
  // duplicam com o check de última parcela acima.
  for (final instance in allInstances) {
    if (instance.template.personId != selfPersonId) continue;
    if (instance.template.endCycle == cycle) {
      endingReleases += instance.amount;
    }
  }

  return CycleBudget(
    cycle: cycle,
    income: income,
    spendable: income - selfSpending - savings,
    selfSpending: selfSpending,
    fixedSpending: fixedSpending,
    dailySpending: dailySpending,
    savings: savings,
    goalSavings: goalSavings,
    reserveWithdrawals: reserveWithdrawals,
    invoices: invoices,
    recurring: recurring,
    endingReleases: endingReleases,
  );
}
