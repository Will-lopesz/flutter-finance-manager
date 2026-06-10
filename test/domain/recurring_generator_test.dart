import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/models/transaction.dart';
import 'package:manager/domain/recurring_generator.dart';

void main() {
  const payday = 16;

  RecurringTemplate template({
    required int id,
    required String description,
    required int cents,
    int dueDay = 20,
    YearMonth start = const YearMonth(2026, 1),
    YearMonth? end,
    bool isSavings = false,
  }) =>
      RecurringTemplate(
        id: id,
        description: description,
        categoryId: 1,
        sourceType: SourceType.account,
        sourceId: 1,
        defaultAmount: Money(cents),
        dueDay: dueDay,
        personId: 1,
        startCycle: start,
        endCycle: end,
        isSavings: isSavings,
      );

  group('generateRecurring', () {
    test('sem fim aparece sempre; antes do início não aparece', () {
      final rent = template(
          id: 1,
          description: 'Aluguel',
          cents: 125000,
          start: const YearMonth(2026, 3));

      expect(
        generateRecurring(
          cycle: const YearMonth(2026, 2),
          templates: [rent],
          overrides: {},
          payday: payday,
        ),
        isEmpty,
      );
      for (final cycle in [const YearMonth(2026, 3), const YearMonth(2030, 7)]) {
        final list = generateRecurring(
          cycle: cycle,
          templates: [rent],
          overrides: {},
          payday: payday,
        );
        expect(list.single.amount.cents, 125000);
      }
    });

    test('financiamento some depois do fim (carro da Ana 1135 até dez/2026)',
        () {
      final car = template(
          id: 1,
          description: 'Financiamento BV',
          cents: 113500,
          start: const YearMonth(2026, 1),
          end: const YearMonth(2026, 12));

      expect(
        generateRecurring(
                cycle: const YearMonth(2026, 12),
                templates: [car],
                overrides: {},
                payday: payday)
            .single
            .amount
            .cents,
        113500,
      );
      expect(
        generateRecurring(
            cycle: const YearMonth(2027, 1),
            templates: [car],
            overrides: {},
            payday: payday),
        isEmpty,
      );
    });

    test('override de valor vale só naquele ciclo', () {
      final energy = template(id: 1, description: 'Energia', cents: 16051);

      final withOverride = generateRecurring(
        cycle: const YearMonth(2026, 6),
        templates: [energy],
        overrides: {1: const Money(19900)},
        payday: payday,
      );
      expect(withOverride.single.amount.cents, 19900);
      expect(withOverride.single.isOverridden, true);

      final nextCycle = generateRecurring(
        cycle: const YearMonth(2026, 7),
        templates: [energy],
        overrides: {},
        payday: payday,
      );
      expect(nextCycle.single.amount.cents, 16051); // não vazou
    });

    test('dueDate dentro da janela do ciclo (regra do payday)', () {
      // água vence dia 5: ciclo Maio -> vence 05/jun
      final water = template(id: 1, description: 'Água', cents: 5402, dueDay: 5);
      // cartão fatura dia 20: ciclo Maio -> vence 20/mai
      final sub = template(id: 2, description: 'Spotify', cents: 3490, dueDay: 20);

      final list = generateRecurring(
        cycle: const YearMonth(2026, 5),
        templates: [water, sub],
        overrides: {},
        payday: payday,
      );
      expect(list[0].dueDate, DateTime(2026, 6, 5));
      expect(list[1].dueDate, DateTime(2026, 5, 20));
    });

    test('dueDay 31 clampa em mês curto', () {
      final t = template(id: 1, description: 'X', cents: 100, dueDay: 31);
      final list = generateRecurring(
        cycle: const YearMonth(2026, 2), // fev: vence 28 (dueDay>=16)
        templates: [t],
        overrides: {},
        payday: payday,
      );
      expect(list.single.dueDate, DateTime(2026, 2, 28));
    });

    test('poupança carrega a flag', () {
      final savings = template(
          id: 1, description: 'Caixinha Futuro', cents: 70000, isSavings: true);
      final list = generateRecurring(
        cycle: const YearMonth(2026, 6),
        templates: [savings],
        overrides: {},
        payday: payday,
      );
      expect(list.single.template.isSavings, true);
    });
  });
}
