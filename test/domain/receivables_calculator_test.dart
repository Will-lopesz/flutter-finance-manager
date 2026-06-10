import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/models/credit_card.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/models/transaction.dart';
import 'package:manager/domain/receivables_calculator.dart';

void main() {
  const payday = 16;
  const selfId = 1;
  const juId = 2;
  const paiId = 3;
  const nuPj = CreditCard(id: 2, name: 'Cartão PJ', closingDay: 15, dueDay: 20);

  Transaction tx({
    required int id,
    required int cents,
    required int personId,
    DateTime? date,
    SourceType sourceType = SourceType.card,
    int sourceId = 2,
    int installments = 1,
  }) =>
      Transaction(
        id: id,
        amount: Money(cents),
        sourceType: sourceType,
        sourceId: sourceId,
        categoryId: 1,
        description: 'tx$id',
        personId: personId,
        date: date ?? DateTime(2026, 6, 1),
        installmentCount: installments,
      );

  test('agrupa por pessoa e exclui o self', () {
    final receivables = calculateReceivables(
      cycle: const YearMonth(2026, 6),
      transactions: [
        tx(id: 1, cents: 50000, personId: juId),
        tx(id: 2, cents: 30000, personId: juId),
        tx(id: 3, cents: 8000, personId: paiId),
        tx(id: 4, cents: 99900, personId: selfId), // meu — fora
      ],
      cards: const [nuPj],
      recurringTemplates: const [],
      recurringOverrides: const {},
      payday: payday,
      selfPersonId: selfId,
    );
    expect(receivables, {
      juId: const Money(80000),
      paiId: const Money(8000),
    });
  });

  test('ciclo sem terceiros = vazio', () {
    final receivables = calculateReceivables(
      cycle: const YearMonth(2026, 6),
      transactions: [tx(id: 1, cents: 1000, personId: selfId)],
      cards: const [nuPj],
      recurringTemplates: const [],
      recurringOverrides: const {},
      payday: payday,
      selfPersonId: selfId,
    );
    expect(receivables, isEmpty);
  });

  test('parcela do ciclo entra; meses sem parcela não', () {
    // 3x de jun a ago: cobra a Ana 10000/ciclo nesses meses, depois zero
    final txs = [
      tx(id: 1, cents: 30000, personId: juId, installments: 3),
    ];
    Map<int, Money> at(YearMonth cycle) => calculateReceivables(
          cycle: cycle,
          transactions: txs,
          cards: const [nuPj],
          recurringTemplates: const [],
          recurringOverrides: const {},
          payday: payday,
          selfPersonId: selfId,
        );
    expect(at(const YearMonth(2026, 7))[juId], const Money(10000));
    expect(at(const YearMonth(2026, 9)), isEmpty);
  });

  test('recorrente de terceiro entra (financiamento da Ana)', () {
    final receivables = calculateReceivables(
      cycle: const YearMonth(2026, 6),
      transactions: const [],
      cards: const [],
      recurringTemplates: [
        RecurringTemplate(
          id: 1,
          description: 'Financiamento BV',
          categoryId: 1,
          sourceType: SourceType.account,
          sourceId: 1,
          defaultAmount: const Money(113500),
          dueDay: 20,
          personId: juId,
          startCycle: const YearMonth(2026, 1),
        ),
      ],
      recurringOverrides: const {},
      payday: payday,
      selfPersonId: selfId,
    );
    expect(receivables, {juId: const Money(113500)});
  });

  test('lançamento em conta de terceiro entra pelo ciclo da data', () {
    final receivables = calculateReceivables(
      cycle: const YearMonth(2026, 6),
      transactions: [
        tx(id: 1, cents: 5000, personId: paiId,
            sourceType: SourceType.account, date: DateTime(2026, 6, 20)),
      ],
      cards: const [],
      recurringTemplates: const [],
      recurringOverrides: const {},
      payday: payday,
      selfPersonId: selfId,
    );
    expect(receivables, {paiId: const Money(5000)});
  });
}
