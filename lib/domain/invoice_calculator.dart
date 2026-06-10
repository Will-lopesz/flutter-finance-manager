import '../core/cycle.dart';
import '../core/money.dart';
import 'billing_cycle_resolver.dart';
import 'installment_scheduler.dart';
import 'models/credit_card.dart';
import 'models/recurring_template.dart';
import 'models/transaction.dart';

/// Um item dentro da fatura: o lançamento + qual parcela dele cai aqui.
class InvoiceEntry {
  final Transaction transaction;

  /// 1-based. 1 de 1 = à vista.
  final int installmentNumber;

  /// Valor DESTA parcela neste ciclo (não o total da compra).
  final Money amount;

  const InvoiceEntry({
    required this.transaction,
    required this.installmentNumber,
    required this.amount,
  });
}

/// Fatura de um cartão num ciclo. Modo híbrido: `total` usa o override
/// manual se existir (IOF/encargo), senão a soma calculada.
class Invoice {
  final int cardId;
  final YearMonth cycle;
  final List<InvoiceEntry> entries;
  final Money computedTotal;
  final Money? override;

  const Invoice({
    required this.cardId,
    required this.cycle,
    required this.entries,
    required this.computedTotal,
    this.override,
  });

  Money get total => override ?? computedTotal;
  bool get isOverridden => override != null;
}

int _lastDay(int year, int month) => DateTime(year, month + 1, 0).day;

/// Calcula a fatura de [card] no [cycle]: para cada lançamento do cartão,
/// resolve em qual ciclo cai a 1ª parcela (fechamento -> fatura ->
/// vencimento -> ciclo) e deriva as parcelas; entra na fatura a parcela cujo
/// ciclo == [cycle]. Parcelas de compras de meses diferentes convivem no
/// mesmo ciclo.
///
/// **Recorrentes no cartão** (Spotify dia 9 no Mercado Pago): o `dueDay` do
/// template é o **dia da cobrança no cartão** — vira uma "compra" mensal que
/// o resolver coloca na fatura/ciclo certos. Entram como entry sintético
/// (transaction com id negativo) e somam no total. Lógica pura — sem I/O.
Invoice calculateInvoice({
  required CreditCard card,
  required YearMonth cycle,
  required List<Transaction> transactions,
  required int payday,
  List<RecurringTemplate> recurringTemplates = const [],
  Map<int, Money> recurringOverrides = const {},
  Money? override,
}) {
  final entries = <InvoiceEntry>[];

  for (final tx in transactions) {
    if (tx.sourceType != SourceType.card || tx.sourceId != card.id) continue;

    final resolution = resolveBillingCycle(
      purchaseDate: tx.date,
      closingDay: card.closingDay,
      dueDay: card.dueDay,
      payday: payday,
    );
    final installments = scheduleInstallments(
      mode: InstallmentInputMode.total,
      amount: tx.amount,
      count: tx.installmentCount,
      firstCycle: resolution.cycle,
    );
    for (final installment in installments) {
      if (installment.cycle == cycle) {
        entries.add(InvoiceEntry(
          transaction: tx,
          installmentNumber: installment.number,
          amount: installment.amount,
        ));
      }
    }
  }

  // Recorrentes cobradas neste cartão: acha o mês de cobrança cuja resolução
  // (fechamento -> vencimento) cai neste ciclo. Candidatos: mês anterior,
  // o do ciclo e o seguinte (a resolução desloca no máximo 1 mês).
  for (final template in recurringTemplates) {
    if (template.sourceType != SourceType.card ||
        template.sourceId != card.id) {
      continue;
    }
    if (!template.isActiveIn(cycle)) continue;

    for (final chargeMonth in [cycle.previous, cycle, cycle.next]) {
      final day = template.dueDay >
              _lastDay(chargeMonth.year, chargeMonth.month)
          ? _lastDay(chargeMonth.year, chargeMonth.month)
          : template.dueDay;
      final chargeDate = DateTime(chargeMonth.year, chargeMonth.month, day);
      final resolution = resolveBillingCycle(
        purchaseDate: chargeDate,
        closingDay: card.closingDay,
        dueDay: card.dueDay,
        payday: payday,
      );
      if (resolution.cycle != cycle) continue;

      entries.add(InvoiceEntry(
        transaction: Transaction(
          // id sintético negativo: não colide com lançamentos reais
          id: -template.id,
          amount: recurringOverrides[template.id] ?? template.defaultAmount,
          sourceType: SourceType.card,
          sourceId: card.id,
          categoryId: template.categoryId,
          description: template.description,
          personId: template.personId,
          date: chargeDate,
          isSavings: template.isSavings,
          savingsCountsToGoal: template.savingsCountsToGoal,
        ),
        installmentNumber: 1,
        amount: recurringOverrides[template.id] ?? template.defaultAmount,
      ));
      break; // só uma cobrança por ciclo
    }
  }

  return Invoice(
    cardId: card.id,
    cycle: cycle,
    entries: entries,
    computedTotal: sumMoney(entries.map((e) => e.amount)),
    override: override,
  );
}
