import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/models/credit_card.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/models/transaction.dart';
import 'package:manager/domain/month_projector.dart';

void main() {
  const payday = 16;
  const selfId = 1;
  const juId = 2;

  // fecha 15, vence 20 -> compra antes do dia 15 cai no ciclo do mesmo mês
  const nu = CreditCard(id: 1, name: 'Nu', closingDay: 15, dueDay: 20);
  const nuPj = CreditCard(id: 2, name: 'Cartão PJ', closingDay: 15, dueDay: 20);

  Transaction tx({
    required int id,
    required int cents,
    required DateTime date,
    int personId = selfId,
    SourceType sourceType = SourceType.card,
    int sourceId = 1,
    int installments = 1,
    bool isSavings = false,
    bool countsToGoal = true,
  }) =>
      Transaction(
        id: id,
        amount: Money(cents),
        sourceType: sourceType,
        sourceId: sourceId,
        categoryId: 1,
        description: 'tx$id',
        personId: personId,
        date: date,
        installmentCount: installments,
        isSavings: isSavings,
        savingsCountsToGoal: countsToGoal,
      );

  RecurringTemplate recurring({
    required int id,
    required int cents,
    int personId = selfId,
    bool isSavings = false,
    YearMonth? end,
    SourceType sourceType = SourceType.account,
    int sourceId = 1,
    int dueDay = 20,
    bool countsToGoal = true,
  }) =>
      RecurringTemplate(
        id: id,
        description: 'rec$id',
        categoryId: 1,
        sourceType: sourceType,
        sourceId: sourceId,
        defaultAmount: Money(cents),
        dueDay: dueDay,
        personId: personId,
        startCycle: const YearMonth(2026, 1),
        endCycle: end,
        isSavings: isSavings,
        savingsCountsToGoal: countsToGoal,
      );

  group('projectCycle', () {
    test('spendable = renda − gastos do usuário − poupança, ignora a-receber',
        () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [nu, nuPj],
        transactions: [
          tx(id: 1, cents: 50000, date: DateTime(2026, 6, 1)), // meu, Nu
          // gasto da Ana no Cartão PJ — NÃO toca o spendable
          tx(id: 2, cents: 300000, date: DateTime(2026, 6, 1),
              personId: juId, sourceId: 2),
          // pix meu (conta) dentro do ciclo (data 20/jun >= payday)
          tx(id: 3, cents: 10000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account),
        ],
        recurringTemplates: [
          recurring(id: 1, cents: 125000), // aluguel meu
          recurring(id: 2, cents: 70000, isSavings: true), // caixinha
        ],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );

      expect(budget.selfSpending.cents, 50000 + 10000 + 125000);
      expect(budget.savings.cents, 70000);
      expect(budget.spendable.cents, 520000 - 185000 - 70000);

      // fatura do Cartão PJ soma tudo (pra pagar o banco), mesmo sendo da Ana
      final pjInvoice =
          budget.invoices.firstWhere((i) => i.cardId == nuPj.id);
      expect(pjInvoice.total.cents, 300000);
    });

    test('poupança avulsa (isSavings na transaction) vai pro bucket certo',
        () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [nu],
        transactions: [
          tx(id: 1, cents: 30000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account, isSavings: true),
        ],
        recurringTemplates: [],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      expect(budget.savings.cents, 30000);
      expect(budget.selfSpending.cents, 0);
    });

    test('ciclo futuro reflete parcela encerrada — orçamento "libera"', () {
      // 3x de jun a ago; em set o spendable volta a subir
      final txs = [
        tx(id: 1, cents: 30000, date: DateTime(2026, 6, 1), installments: 3),
      ];
      CycleBudget at(YearMonth cycle) => projectCycle(
            cycle: cycle,
            income: const Money(100000),
            cards: const [nu],
            transactions: txs,
            recurringTemplates: [],
            recurringOverrides: {},
            invoiceOverrides: {},
            payday: payday,
            selfPersonId: selfId,
          );

      expect(at(const YearMonth(2026, 8)).spendable.cents, 100000 - 10000);
      expect(at(const YearMonth(2026, 9)).spendable.cents, 100000); // liberou
      // e o ciclo da última parcela sinaliza o quanto libera
      expect(at(const YearMonth(2026, 8)).endingReleases.cents, 10000);
    });

    test('financiamento que termina sinaliza release e some depois', () {
      final templates = [
        recurring(id: 1, cents: 113500, end: const YearMonth(2026, 12)),
      ];
      CycleBudget at(YearMonth cycle) => projectCycle(
            cycle: cycle,
            income: const Money(500000),
            cards: const [],
            transactions: [],
            recurringTemplates: templates,
            recurringOverrides: {},
            invoiceOverrides: {},
            payday: payday,
            selfPersonId: selfId,
          );

      expect(at(const YearMonth(2026, 12)).endingReleases.cents, 113500);
      expect(at(const YearMonth(2027, 1)).selfSpending.cents, 0);
      expect(at(const YearMonth(2027, 1)).spendable.cents, 500000);
    });

    test('recorrente no cartão: conta UMA vez, na fatura, fora da lista',
        () {
      // Spotify dia 9 no Nu (fecha 15/vence 20): entra na fatura de jun
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(500000),
        cards: const [nu],
        transactions: [],
        recurringTemplates: [
          recurring(id: 1, cents: 3490,
              sourceType: SourceType.card, sourceId: nu.id, dueDay: 9),
        ],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      // fatura inclui
      expect(budget.invoices.single.total.cents, 3490);
      // gasto contado UMA vez
      expect(budget.selfSpending.cents, 3490);
      expect(budget.spendable.cents, 500000 - 3490);
      // lista de contas a pagar NÃO mostra (vive dentro da fatura)
      expect(budget.recurring, isEmpty);
    });

    test('override de recorrente entra no ciclo certo', () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(500000),
        cards: const [],
        transactions: [],
        recurringTemplates: [recurring(id: 1, cents: 16051)],
        recurringOverrides: {1: const Money(19900)},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      expect(budget.selfSpending.cents, 19900);
    });
  });

  group('split fixo/dia-a-dia + goalSavings', () {
    test('recorrente=fixo, avulso=dia-a-dia; soma bate com selfSpending', () {
      // Caso real: aluguel (recorrente conta) + Spotify (recorrente cartão) +
      // mercado avulso (cartão) + pix avulso (conta).
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [nu],
        transactions: [
          tx(id: 1, cents: 50000, date: DateTime(2026, 6, 1)), // mercado, Nu
          tx(id: 3, cents: 10000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account), // pix avulso
        ],
        recurringTemplates: [
          recurring(id: 1, cents: 125000), // aluguel (conta)
          recurring(id: 2, cents: 3490,
              sourceType: SourceType.card, sourceId: nu.id, dueDay: 9), // Spotify
        ],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );

      expect(budget.fixedSpending.cents, 125000 + 3490); // recorrentes
      expect(budget.dailySpending.cents, 50000 + 10000); // avulsos
      // invariante preservada
      expect(budget.fixedSpending.cents + budget.dailySpending.cents,
          budget.selfSpending.cents);
    });

    test('parcela de cartão conta como FIXO (não dia-a-dia) enquanto dura', () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [nu],
        transactions: [
          // compra 30000 em 3x -> 10000/ciclo, 1ª parcela em jun
          tx(id: 1, cents: 30000, date: DateTime(2026, 6, 1), installments: 3),
          // compra à vista -> dia-a-dia
          tx(id: 2, cents: 8000, date: DateTime(2026, 6, 2)),
        ],
        recurringTemplates: const [],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      expect(budget.fixedSpending.cents, 10000); // parcela ocupa os fixos
      expect(budget.dailySpending.cents, 8000); // só a compra à vista
    });

    test('poupança e a-receber não vazam pros buckets de gasto', () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [nu, nuPj],
        transactions: [
          // aporte avulso meu (poupança)
          tx(id: 1, cents: 30000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account, isSavings: true),
          // gasto da Ana (a-receber) — não é meu
          tx(id: 2, cents: 80000, date: DateTime(2026, 6, 1),
              personId: juId, sourceId: 2),
        ],
        recurringTemplates: [],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      expect(budget.fixedSpending.cents, 0);
      expect(budget.dailySpending.cents, 0);
      expect(budget.savings.cents, 30000);
    });

    test('goalSavings só conta aportes com savingsCountsToGoal', () {
      final budget = projectCycle(
        cycle: const YearMonth(2026, 6),
        income: const Money(520000),
        cards: const [],
        transactions: [
          // aporte que conta pra meta
          tx(id: 1, cents: 70000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account, isSavings: true),
          // reserva de outro motivo (não conta)
          tx(id: 2, cents: 30000, date: DateTime(2026, 6, 20),
              sourceType: SourceType.account,
              isSavings: true, countsToGoal: false),
        ],
        recurringTemplates: [
          // caixinha recorrente que conta
          recurring(id: 1, cents: 50000, isSavings: true),
          // reserva recorrente que não conta
          recurring(id: 2, cents: 20000, isSavings: true, countsToGoal: false),
        ],
        recurringOverrides: {},
        invoiceOverrides: {},
        payday: payday,
        selfPersonId: selfId,
      );
      // savings = tudo; goalSavings = só os que contam
      expect(budget.savings.cents, 70000 + 30000 + 50000 + 20000);
      expect(budget.goalSavings.cents, 70000 + 50000);
    });
  });
}
