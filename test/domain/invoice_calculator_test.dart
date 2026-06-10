import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/invoice_calculator.dart';
import 'package:manager/domain/models/credit_card.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/models/transaction.dart';

void main() {
  // Cartão real do usuário: fecha 15, vence 20 -> vence sempre no ciclo do
  // mês do vencimento (20 >= payday 16).
  const card =
      CreditCard(id: 1, name: 'PicPay', closingDay: 15, dueDay: 20);
  const payday = 16;

  Transaction tx({
    required int id,
    required int cents,
    required DateTime date,
    int installments = 1,
    int cardId = 1,
    int personId = 1,
  }) =>
      Transaction(
        id: id,
        amount: Money(cents),
        sourceType: SourceType.card,
        sourceId: cardId,
        categoryId: 1,
        description: 'tx$id',
        personId: personId,
        date: date,
        installmentCount: installments,
      );

  group('calculateInvoice', () {
    test('soma lançamentos à vista do ciclo', () {
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: [
          tx(id: 1, cents: 1000, date: DateTime(2026, 6, 1)), // fecha 15/6
          tx(id: 2, cents: 2500, date: DateTime(2026, 6, 10)),
          tx(id: 3, cents: 9999, date: DateTime(2026, 6, 20)), // próx fatura
        ],
      );
      expect(invoice.computedTotal.cents, 3500);
      expect(invoice.entries.length, 2);
    });

    test('fatura vazia = 0', () {
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: [],
      );
      expect(invoice.total.cents, 0);
      expect(invoice.entries, isEmpty);
    });

    test('override sobrepõe a soma; remover volta pro calculado', () {
      final txs = [tx(id: 1, cents: 1000, date: DateTime(2026, 6, 1))];
      final overridden = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: txs,
        override: const Money(1234),
      );
      expect(overridden.total.cents, 1234);
      expect(overridden.isOverridden, true);
      expect(overridden.computedTotal.cents, 1000); // soma preservada

      final plain = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: txs,
      );
      expect(plain.total.cents, 1000);
    });

    test('parcelas de compras de meses distintos convivem no mesmo ciclo',
        () {
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 8),
        payday: payday,
        transactions: [
          // 3x começando jun -> parcela 3/3 cai em ago
          tx(id: 1, cents: 30000, date: DateTime(2026, 6, 1), installments: 3),
          // 2x começando jul -> parcela 2/2 cai em ago
          tx(id: 2, cents: 5000, date: DateTime(2026, 7, 1), installments: 2),
          // à vista de ago
          tx(id: 3, cents: 700, date: DateTime(2026, 8, 1)),
        ],
      );
      expect(invoice.entries.length, 3);
      expect(invoice.computedTotal.cents, 10000 + 2500 + 700);
      final numbers = {
        for (final e in invoice.entries) e.transaction.id: e.installmentNumber
      };
      expect(numbers, {1: 3, 2: 2, 3: 1});
    });

    test('ignora lançamentos de outros cartões e de contas', () {
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: [
          tx(id: 1, cents: 1000, date: DateTime(2026, 6, 1)),
          tx(id: 2, cents: 2000, date: DateTime(2026, 6, 1), cardId: 99),
          Transaction(
            id: 3,
            amount: const Money(3000),
            sourceType: SourceType.account,
            sourceId: 1,
            categoryId: 1,
            description: 'pix',
            personId: 1,
            date: DateTime(2026, 6, 1),
          ),
        ],
      );
      expect(invoice.computedTotal.cents, 1000);
    });

    test('recorrente no cartão entra na fatura do ciclo certo', () {
      // Spotify cobra dia 9; cartão fecha 15, vence 20 -> cobrança de
      // 09/jun entra na fatura que fecha 15/jun -> ciclo Junho
      final spotify = RecurringTemplate(
        id: 7,
        description: 'Spotify',
        categoryId: 1,
        sourceType: SourceType.card,
        sourceId: card.id,
        defaultAmount: const Money(3490),
        dueDay: 9,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
      );
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: [tx(id: 1, cents: 1000, date: DateTime(2026, 6, 1))],
        recurringTemplates: [spotify],
      );
      expect(invoice.computedTotal.cents, 1000 + 3490);
      final entry = invoice.entries
          .firstWhere((e) => e.transaction.description == 'Spotify');
      expect(entry.transaction.id, -7); // sintético
      expect(entry.transaction.date, DateTime(2026, 6, 9));

      // e aparece TODO ciclo enquanto ativa
      final july = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 7),
        payday: payday,
        transactions: const [],
        recurringTemplates: [spotify],
      );
      expect(july.computedTotal.cents, 3490);
    });

    test('cobrança DEPOIS do fechamento desloca pra fatura seguinte', () {
      // cobra dia 16, cartão fecha 15 -> cobrança de 16/mai entra na
      // fatura de jun (vence 20/jun) -> ciclo Junho
      final sub = RecurringTemplate(
        id: 8,
        description: 'YouTube',
        categoryId: 1,
        sourceType: SourceType.card,
        sourceId: card.id,
        defaultAmount: const Money(2695),
        dueDay: 16,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
      );
      final june = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: const [],
        recurringTemplates: [sub],
      );
      // cobrança de 16/mai -> fecha 15/jun -> ciclo jun ✓ (uma só)
      expect(june.entries.length, 1);
      expect(june.entries.single.transaction.date, DateTime(2026, 5, 16));
    });

    test('override de valor da recorrente vale na fatura', () {
      final sub = RecurringTemplate(
        id: 9,
        description: 'Spotify',
        categoryId: 1,
        sourceType: SourceType.card,
        sourceId: card.id,
        defaultAmount: const Money(3490),
        dueDay: 9,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
      );
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: const [],
        recurringTemplates: [sub],
        recurringOverrides: {9: const Money(3990)},
      );
      expect(invoice.computedTotal.cents, 3990);
    });

    test('recorrente de OUTRO cartão ou conta não entra', () {
      final otherCard = RecurringTemplate(
        id: 10,
        description: 'X',
        categoryId: 1,
        sourceType: SourceType.card,
        sourceId: 99,
        defaultAmount: const Money(1000),
        dueDay: 9,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
      );
      final account = RecurringTemplate(
        id: 11,
        description: 'Aluguel',
        categoryId: 1,
        sourceType: SourceType.account,
        sourceId: 1,
        defaultAmount: const Money(125000),
        dueDay: 5,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
      );
      final invoice = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: const [],
        recurringTemplates: [otherCard, account],
      );
      expect(invoice.entries, isEmpty);
    });

    test('resíduo de centavos aparece na parcela certa da fatura', () {
      // 100,00 em 3x: 1ª = 33,34 (jun), demais 33,33
      final june = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 6),
        payday: payday,
        transactions: [
          tx(id: 1, cents: 10000, date: DateTime(2026, 6, 1), installments: 3),
        ],
      );
      expect(june.computedTotal.cents, 3334);

      final july = calculateInvoice(
        card: card,
        cycle: const YearMonth(2026, 7),
        payday: payday,
        transactions: [
          tx(id: 1, cents: 10000, date: DateTime(2026, 6, 1), installments: 3),
        ],
      );
      expect(july.computedTotal.cents, 3333);
    });
  });
}
