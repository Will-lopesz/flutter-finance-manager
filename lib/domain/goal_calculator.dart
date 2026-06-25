import '../core/cycle.dart';
import '../core/money.dart';
import 'billing_cycle_resolver.dart';
import 'installment_scheduler.dart';
import 'models/credit_card.dart';
import 'models/recurring_template.dart';
import 'models/transaction.dart';
import 'month_projector.dart';

/// Configuração das metas de renda (derivada das settings). Mantida separada
/// de `AppSettings` pra o cálculo ser puro e testável sem tocar repositório.
class GoalConfig {
  final double savingsTargetPct; // meta poupança mensal (ex: 0.20)
  final double fixedCapPct; // teto gastos fixos (ex: 0.50)
  final double dailyTargetPct; // meta dia-a-dia (ex: 0.30)
  final int milestoneMultiple; // marco do pote (ex: 6×)
  final int goalMultiple; // objetivo do pote (ex: 93×)
  final Money investedBase; // saldo já guardado na âncora
  final YearMonth? investedAnchor; // ciclo a partir do qual aportes somam

  const GoalConfig({
    required this.savingsTargetPct,
    required this.fixedCapPct,
    required this.dailyTargetPct,
    required this.milestoneMultiple,
    required this.goalMultiple,
    this.investedBase = const Money(0),
    this.investedAnchor,
  });
}

/// Saúde de uma meta, traduzida em cor pela UI (good=verde, warning=âmbar,
/// bad=vermelho). Regra de negócio mora aqui, não na tela.
enum GoalHealth { good, warning, bad }

/// Uma meta mensal: alvo (ou teto) vs realizado do ciclo.
class MonthlyGoal {
  final Money target; // alvo (meta) ou limite (teto)
  final Money actual; // realizado no ciclo
  final bool isCap; // true = teto (estourar é ruim); false = meta a perseguir

  const MonthlyGoal({
    required this.target,
    required this.actual,
    this.isCap = false,
  });

  /// Quanto falta pro alvo / quanto ainda cabe abaixo do teto (pode ser
  /// negativo se estourou).
  Money get remaining => Money(target.cents - actual.cents);

  /// Passou do alvo/teto.
  bool get exceeded => actual.cents > target.cents;

  /// Fração realizada do alvo (0..1+), pra barra de progresso. 0 se alvo zero.
  double get ratio => target.cents == 0 ? 0 : actual.cents / target.cents;

  /// Saúde da meta em 3 faixas.
  /// - Teto (gastar): folga até 80% = good; 80–100% = warning; >100% = bad.
  /// - Alvo (guardar): bateu (≥100%) = good; 50–99% = warning; <50% = bad.
  ///   Quanto menos guardou, mais "vermelho" — abaixo de 50% já é bad.
  GoalHealth get health {
    if (isCap) {
      if (ratio > 1.0) return GoalHealth.bad;
      if (ratio >= 0.8) return GoalHealth.warning;
      return GoalHealth.good;
    }
    if (ratio >= 1.0) return GoalHealth.good;
    if (ratio >= 0.5) return GoalHealth.warning;
    return GoalHealth.bad;
  }
}

/// Saldo do pote: travado (ciclos fechados) + contribuição do ciclo em aberto.
class InvestedBalance {
  final Money locked; // base + aportes-que-contam de ciclos já fechados
  final Money open; // aporte-que-conta do ciclo atual (ainda não consolidado)

  const InvestedBalance({required this.locked, required this.open});
}

/// Retrato completo das metas num ciclo: 3 metas mensais + pote acumulado.
class GoalStatus {
  final MonthlyGoal savings; // meta poupança (todo isSavings do ciclo)
  final MonthlyGoal fixedCap; // teto gastos fixos/recorrentes
  final MonthlyGoal daily; // meta gastos do dia-a-dia
  final Money lockedBalance; // saldo consolidado do pote
  final Money openContribution; // aporte do ciclo em aberto
  final Money milestoneTarget; // salário × milestoneMultiple (6×)
  final Money goalTarget; // salário × goalMultiple (93×)

  const GoalStatus({
    required this.savings,
    required this.fixedCap,
    required this.daily,
    required this.lockedBalance,
    required this.openContribution,
    required this.milestoneTarget,
    required this.goalTarget,
  });

  bool get milestoneReached => lockedBalance.cents >= milestoneTarget.cents;

  /// Progresso até o objetivo final (0..1+).
  double get goalProgress =>
      goalTarget.cents == 0 ? 0 : lockedBalance.cents / goalTarget.cents;

  /// Progresso até o marco intermediário (0..1+).
  double get milestoneProgress => milestoneTarget.cents == 0
      ? 0
      : lockedBalance.cents / milestoneTarget.cents;
}

Money _targetOf(Money income, double pct) =>
    Money((income.cents * pct).round());

/// Ciclos em que uma compra parcelada faria os gastos fixos passarem do teto
/// (`fixedCap`). Projeta cada ciclo que a parcela ocupa com a compra incluída e
/// compara `fixedSpending` ao teto. Vazio quando: não é parcelada (`count<=1`),
/// não é de cartão, teto indefinido (`<=0`), cartão não encontrado, ou a compra
/// é de terceiro (não entra nos fixos do usuário — vira a-receber).
///
/// Usado no lançamento pra avisar (não bloquear) antes de confirmar.
List<YearMonth> installmentCyclesOverFixedCap({
  required Transaction prospective,
  required Money fixedCap,
  required Money income,
  required List<CreditCard> cards,
  required List<Transaction> existingTransactions,
  required List<RecurringTemplate> recurringTemplates,
  required Map<int, Money> recurringOverrides,
  required Map<int, Money> invoiceOverrides,
  required int payday,
  required int selfPersonId,
}) {
  if (prospective.installmentCount <= 1) return const [];
  if (prospective.sourceType != SourceType.card) return const [];
  if (fixedCap.cents <= 0) return const [];
  if (prospective.personId != selfPersonId) return const [];
  CreditCard? card;
  for (final c in cards) {
    if (c.id == prospective.sourceId) {
      card = c;
      break;
    }
  }
  if (card == null) return const [];

  final resolution = resolveBillingCycle(
    purchaseDate: prospective.date,
    closingDay: card.closingDay,
    dueDay: card.dueDay,
    payday: payday,
  );
  final installments = scheduleInstallments(
    mode: InstallmentInputMode.total,
    amount: prospective.amount,
    count: prospective.installmentCount,
    firstCycle: resolution.cycle,
  );
  final txs = [...existingTransactions, prospective];
  final over = <YearMonth>[];
  for (final inst in installments) {
    final budget = projectCycle(
      cycle: inst.cycle,
      income: income,
      cards: cards,
      transactions: txs,
      recurringTemplates: recurringTemplates,
      recurringOverrides: recurringOverrides,
      invoiceOverrides: invoiceOverrides,
      payday: payday,
      selfPersonId: selfPersonId,
    );
    if (budget.fixedSpending.cents > fixedCap.cents) over.add(inst.cycle);
  }
  return over;
}

/// Variação do pote num ciclo: aportes-que-contam (self, isSavings &&
/// savingsCountsToGoal) MENOS pagamentos feitos pela reserva de emergência.
/// Reaproveita a projeção do orçamento (`goalSavings` e `reserveWithdrawals`).
/// Nota: usa o valor default das recorrentes (overrides por ciclo de aporte
/// são raros e não são reidratados aqui).
Money _potDeltaAt(
  YearMonth cycle, {
  required List<CreditCard> cards,
  required List<Transaction> transactions,
  required List<RecurringTemplate> recurringTemplates,
  required int payday,
  required int selfPersonId,
}) {
  final budget = projectCycle(
    cycle: cycle,
    income: const Money(0), // não afeta goalSavings/reserveWithdrawals
    cards: cards,
    transactions: transactions,
    recurringTemplates: recurringTemplates,
    recurringOverrides: const {},
    invoiceOverrides: const {},
    payday: payday,
    selfPersonId: selfPersonId,
  );
  return budget.goalSavings - budget.reserveWithdrawals;
}

/// Saldo do pote: `base + Σ aportes-que-contam` de ciclos fechados no
/// intervalo `[âncora, cicloAtual)`; o ciclo atual fica como contribuição em
/// aberto. Aportes anteriores à âncora ficam dentro do `investedBase` (sem
/// double-count). Sem âncora definida, conta só a partir do ciclo atual.
InvestedBalance investedBalance({
  required GoalConfig config,
  required YearMonth currentCycle,
  required List<CreditCard> cards,
  required List<Transaction> transactions,
  required List<RecurringTemplate> recurringTemplates,
  required int payday,
  required int selfPersonId,
}) {
  Money savingsAt(YearMonth cycle) => _potDeltaAt(
        cycle,
        cards: cards,
        transactions: transactions,
        recurringTemplates: recurringTemplates,
        payday: payday,
        selfPersonId: selfPersonId,
      );

  final anchor = config.investedAnchor ?? currentCycle;
  var locked = config.investedBase;
  for (var c = anchor; c.compareTo(currentCycle) < 0; c = c.next) {
    locked += savingsAt(c);
  }
  // Ciclo atual antes da âncora não contribui (está dentro do base).
  final open = currentCycle.compareTo(anchor) >= 0
      ? savingsAt(currentCycle)
      : const Money(0);
  return InvestedBalance(locked: locked, open: open);
}

/// Compõe as 3 metas mensais (do orçamento já projetado) com o pote acumulado.
/// `defaultIncome` é a base estável (não a renda ajustada do ciclo).
GoalStatus calculateGoals({
  required YearMonth currentCycle,
  required Money defaultIncome,
  required GoalConfig config,
  required CycleBudget currentBudget,
  required List<CreditCard> cards,
  required List<Transaction> transactions,
  required List<RecurringTemplate> recurringTemplates,
  required int payday,
  required int selfPersonId,
}) {
  final balance = investedBalance(
    config: config,
    currentCycle: currentCycle,
    cards: cards,
    transactions: transactions,
    recurringTemplates: recurringTemplates,
    payday: payday,
    selfPersonId: selfPersonId,
  );

  return GoalStatus(
    savings: MonthlyGoal(
      target: _targetOf(defaultIncome, config.savingsTargetPct),
      actual: currentBudget.savings,
    ),
    fixedCap: MonthlyGoal(
      target: _targetOf(defaultIncome, config.fixedCapPct),
      actual: currentBudget.fixedSpending,
      isCap: true,
    ),
    daily: MonthlyGoal(
      target: _targetOf(defaultIncome, config.dailyTargetPct),
      actual: currentBudget.dailySpending,
      isCap: true, // dia-a-dia é teto: estourar é ruim, gastar menos é bom.
    ),
    lockedBalance: balance.locked,
    openContribution: balance.open,
    milestoneTarget: defaultIncome * config.milestoneMultiple,
    goalTarget: defaultIncome * config.goalMultiple,
  );
}
