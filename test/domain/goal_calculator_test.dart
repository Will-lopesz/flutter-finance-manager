import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/goal_calculator.dart';
import 'package:manager/domain/models/credit_card.dart';
import 'package:manager/domain/models/transaction.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/month_projector.dart';

void main() {
  const payday = 16;
  const selfId = 1;
  const income = Money(500000); // R$ 5.000

  const config = GoalConfig(
    savingsTargetPct: 0.20,
    fixedCapPct: 0.50,
    dailyTargetPct: 0.30,
    milestoneMultiple: 6,
    goalMultiple: 93,
  );

  Transaction savingTx({
    required int id,
    required int cents,
    required DateTime date,
    bool countsToGoal = true,
  }) =>
      Transaction(
        id: id,
        amount: Money(cents),
        sourceType: SourceType.account,
        sourceId: 1,
        categoryId: 1,
        description: 'aporte$id',
        personId: selfId,
        date: date,
        isSavings: true,
        savingsCountsToGoal: countsToGoal,
      );

  Transaction reserveTx({
    required int id,
    required int cents,
    required DateTime date,
  }) =>
      Transaction(
        id: id,
        amount: Money(cents),
        sourceType: SourceType.reserve,
        sourceId: 0,
        categoryId: 1,
        description: 'reserva$id',
        personId: selfId,
        date: date,
      );

  CycleBudget budgetFor(YearMonth cycle, List<Transaction> txs,
          List<RecurringTemplate> tpls) =>
      projectCycle(
        cycle: cycle,
        income: income,
        cards: const [],
        transactions: txs,
        recurringTemplates: tpls,
        recurringOverrides: const {},
        invoiceOverrides: const {},
        payday: payday,
        selfPersonId: selfId,
      );

  group('metas mensais', () {
    test('alvos derivam do salário; realizado vem dos buckets', () {
      final cycle = const YearMonth(2026, 6);
      final txs = [
        // aporte de poupança 1000 (dia 20 -> ciclo jun)
        savingTx(id: 1, cents: 100000, date: DateTime(2026, 6, 20)),
        // gasto avulso (dia-a-dia) 800
        Transaction(
          id: 2,
          amount: const Money(80000),
          sourceType: SourceType.account,
          sourceId: 1,
          categoryId: 1,
          description: 'mercado',
          personId: selfId,
          date: DateTime(2026, 6, 20),
        ),
      ];
      final tpls = [
        // aluguel recorrente 2000 (fixo)
        RecurringTemplate(
          id: 1,
          description: 'aluguel',
          categoryId: 1,
          sourceType: SourceType.account,
          sourceId: 1,
          defaultAmount: const Money(200000),
          dueDay: 20,
          personId: selfId,
          startCycle: const YearMonth(2026, 1),
        ),
      ];
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: config,
        currentBudget: budgetFor(cycle, txs, tpls),
        cards: const [],
        transactions: txs,
        recurringTemplates: tpls,
        payday: payday,
        selfPersonId: selfId,
      );

      // alvos: 20% / 50% / 30% de 5000
      expect(status.savings.target.cents, 100000);
      expect(status.fixedCap.target.cents, 250000);
      expect(status.daily.target.cents, 150000);
      // realizados
      expect(status.savings.actual.cents, 100000); // bateu a meta
      expect(status.fixedCap.actual.cents, 200000); // dentro do teto
      expect(status.daily.actual.cents, 80000);
      // teto de fixos não estourou
      expect(status.fixedCap.isCap, isTrue);
      expect(status.fixedCap.exceeded, isFalse);
      // dia-a-dia também é teto (gastar menos é bom)
      expect(status.daily.isCap, isTrue);
      // poupança é alvo a perseguir, não teto
      expect(status.savings.isCap, isFalse);
    });

    test('teto de gastos fixos estourado é sinalizado', () {
      final cycle = const YearMonth(2026, 6);
      final tpls = [
        RecurringTemplate(
          id: 1,
          description: 'aluguel caro',
          categoryId: 1,
          sourceType: SourceType.account,
          sourceId: 1,
          defaultAmount: const Money(300000), // 3000 > teto 2500
          dueDay: 20,
          personId: selfId,
          startCycle: const YearMonth(2026, 1),
        ),
      ];
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: config,
        currentBudget: budgetFor(cycle, const [], tpls),
        cards: const [],
        transactions: const [],
        recurringTemplates: tpls,
        payday: payday,
        selfPersonId: selfId,
      );
      expect(status.fixedCap.exceeded, isTrue);
      expect(status.fixedCap.remaining.cents, 250000 - 300000); // negativo
    });
  });

  group('pote acumulado', () {
    test('marco e objetivo derivam do salário', () {
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: config,
        currentBudget: budgetFor(cycle, const [], const []),
        cards: const [],
        transactions: const [],
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      expect(status.milestoneTarget.cents, 500000 * 6);
      expect(status.goalTarget.cents, 500000 * 93);
    });

    test('lockedBalance = base + aportes-que-contam de ciclos fechados', () {
      // âncora em abril; aportes que contam em abr e mai (fechados); jun aberto
      final txs = [
        savingTx(id: 1, cents: 100000, date: DateTime(2026, 4, 20)), // abr
        savingTx(id: 2, cents: 200000, date: DateTime(2026, 5, 20)), // mai
        savingTx(id: 3, cents: 300000, date: DateTime(2026, 6, 20)), // jun (aberto)
      ];
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedBase: const Money(1000000), // 10k já guardados
        investedAnchor: const YearMonth(2026, 4),
      );
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: cfg,
        currentBudget: budgetFor(cycle, txs, const []),
        cards: const [],
        transactions: txs,
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      // travado = base + abr + mai (jun é aberto)
      expect(status.lockedBalance.cents, 1000000 + 100000 + 200000);
      expect(status.openContribution.cents, 300000);
    });

    test('aportes antes da âncora ficam dentro do base (sem double-count)', () {
      final txs = [
        savingTx(id: 1, cents: 100000, date: DateTime(2026, 3, 20)), // antes
        savingTx(id: 2, cents: 200000, date: DateTime(2026, 5, 20)), // depois
      ];
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedBase: const Money(500000),
        investedAnchor: const YearMonth(2026, 4),
      );
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: cfg,
        currentBudget: budgetFor(cycle, txs, const []),
        cards: const [],
        transactions: txs,
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      // só mai (200k) conta; mar fica embutido no base
      expect(status.lockedBalance.cents, 500000 + 200000);
    });

    test('reservas que não contam ficam fora do pote', () {
      final txs = [
        savingTx(id: 1, cents: 100000, date: DateTime(2026, 5, 20)),
        savingTx(id: 2, cents: 50000, date: DateTime(2026, 5, 20),
            countsToGoal: false),
      ];
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedAnchor: const YearMonth(2026, 5),
      );
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: cfg,
        currentBudget: budgetFor(cycle, txs, const []),
        cards: const [],
        transactions: txs,
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      expect(status.lockedBalance.cents, 100000); // só o que conta
    });

    test('pagamento pela reserva abate o pote (saída do saldo guardado)', () {
      final txs = [
        savingTx(id: 1, cents: 100000, date: DateTime(2026, 5, 20)), // aporte mai
        reserveTx(id: 2, cents: 30000, date: DateTime(2026, 5, 22)), // saída mai (fechado)
        reserveTx(id: 3, cents: 20000, date: DateTime(2026, 6, 20)), // saída jun (aberto)
      ];
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedAnchor: const YearMonth(2026, 5),
      );
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: cfg,
        currentBudget: budgetFor(cycle, txs, const []),
        cards: const [],
        transactions: txs,
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      // travado: mai = aporte 100k − retirada 30k = 70k
      expect(status.lockedBalance.cents, 70000);
      // aberto: jun só tem retirada 20k -> −20k
      expect(status.openContribution.cents, -20000);
    });

    test('marco atingido quando saldo >= milestoneTarget', () {
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedBase: const Money(500000 * 6), // exatamente o marco
        investedAnchor: const YearMonth(2026, 6),
      );
      final cycle = const YearMonth(2026, 6);
      final status = calculateGoals(
        currentCycle: cycle,
        defaultIncome: income,
        config: cfg,
        currentBudget: budgetFor(cycle, const [], const []),
        cards: const [],
        transactions: const [],
        recurringTemplates: const [],
        payday: payday,
        selfPersonId: selfId,
      );
      expect(status.milestoneReached, isTrue);
    });

    test('editar aporte de ciclo passado muda o saldo travado', () {
      final cfg = GoalConfig(
        savingsTargetPct: 0.20,
        fixedCapPct: 0.50,
        dailyTargetPct: 0.30,
        milestoneMultiple: 6,
        goalMultiple: 93,
        investedAnchor: const YearMonth(2026, 5),
      );
      final cycle = const YearMonth(2026, 6);
      Money lockedWith(List<Transaction> txs) => calculateGoals(
            currentCycle: cycle,
            defaultIncome: income,
            config: cfg,
            currentBudget: budgetFor(cycle, txs, const []),
            cards: const [],
            transactions: txs,
            recurringTemplates: const [],
            payday: payday,
            selfPersonId: selfId,
          ).lockedBalance;

      final before =
          lockedWith([savingTx(id: 1, cents: 100000, date: DateTime(2026, 5, 20))]);
      final after =
          lockedWith([savingTx(id: 1, cents: 180000, date: DateTime(2026, 5, 20))]);
      expect(before.cents, 100000);
      expect(after.cents, 180000);
    });
  });

  group('checagem de teto de fixos no parcelamento', () {
    // income 5000, fixedCapPct 0.50 -> teto 2500. Cartão fecha 15, vence 20.
    const card = CreditCard(id: 1, name: 'C', closingDay: 15, dueDay: 20);
    const fixedCap = Money(250000);

    Transaction parcela(int totalCents, int count) => Transaction(
          id: 1 << 30,
          amount: Money(totalCents),
          sourceType: SourceType.card,
          sourceId: 1,
          categoryId: 1,
          description: 'compra',
          personId: selfId,
          date: DateTime(2026, 6, 1),
          installmentCount: count,
        );

    List<YearMonth> check(Transaction p) => installmentCyclesOverFixedCap(
          prospective: p,
          fixedCap: fixedCap,
          income: income,
          cards: const [card],
          existingTransactions: const [],
          recurringTemplates: const [],
          recurringOverrides: const {},
          invoiceOverrides: const {},
          payday: payday,
          selfPersonId: selfId,
        );

    test('parcela dentro do teto não sinaliza nada', () {
      // 3000 em 3x -> 1000/ciclo < 2500
      expect(check(parcela(300000, 3)), isEmpty);
    });

    test('parcela acima do teto sinaliza todos os ciclos ocupados', () {
      // 9000 em 3x -> 3000/ciclo > 2500, nos 3 ciclos
      expect(check(parcela(900000, 3)).length, 3);
    });

    test('compra à vista nunca sinaliza (só parcelado)', () {
      expect(check(parcela(900000, 1)), isEmpty);
    });

    test('teto indefinido (renda 0) não sinaliza', () {
      final over = installmentCyclesOverFixedCap(
        prospective: parcela(900000, 3),
        fixedCap: const Money(0),
        income: const Money(0),
        cards: const [card],
        existingTransactions: const [],
        recurringTemplates: const [],
        recurringOverrides: const {},
        invoiceOverrides: const {},
        payday: payday,
        selfPersonId: selfId,
      );
      expect(over, isEmpty);
    });
  });

  group('GoalHealth (faixas de cor)', () {
    MonthlyGoal cap(int actual) =>
        MonthlyGoal(target: const Money(1000), actual: Money(actual), isCap: true);
    MonthlyGoal goal(int actual) =>
        MonthlyGoal(target: const Money(1000), actual: Money(actual));

    test('teto: folga <80% verde, 80–100% âmbar, >100% vermelho', () {
      expect(cap(700).health, GoalHealth.good); // 70%
      expect(cap(800).health, GoalHealth.warning); // 80% (limiar)
      expect(cap(1000).health, GoalHealth.warning); // 100% exato ainda cabe
      expect(cap(1001).health, GoalHealth.bad); // estourou
    });

    test('alvo: ≥100% verde, 50–99% âmbar, <50% vermelho', () {
      expect(goal(1000).health, GoalHealth.good); // bateu
      expect(goal(1200).health, GoalHealth.good); // passou, ótimo
      expect(goal(500).health, GoalHealth.warning); // 50% (limiar)
      expect(goal(900).health, GoalHealth.warning); // 90%
      expect(goal(499).health, GoalHealth.bad); // <50%, longe
      expect(goal(0).health, GoalHealth.bad); // nada guardado
    });
  });
}
