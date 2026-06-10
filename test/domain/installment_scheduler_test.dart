import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/installment_scheduler.dart';

void main() {
  group('scheduleInstallments — modo total', () {
    test('divisão exata: 120,00 em 3x = 40,00 cada', () {
      final list = scheduleInstallments(
        mode: InstallmentInputMode.total,
        amount: const Money(12000),
        count: 3,
        firstCycle: const YearMonth(2026, 6),
      );
      expect(list.map((i) => i.amount.cents), [4000, 4000, 4000]);
    });

    test('resíduo de centavos concentra na 1ª: 100,00 em 3x', () {
      final list = scheduleInstallments(
        mode: InstallmentInputMode.total,
        amount: const Money(10000),
        count: 3,
        firstCycle: const YearMonth(2026, 6),
      );
      expect(list.map((i) => i.amount.cents), [3334, 3333, 3333]);
      expect(installmentsTotal(list).cents, 10000); // soma fecha EXATA
    });

    test('soma fecha exata pra qualquer combinação', () {
      for (final (cents, n) in [(9999, 7), (101, 2), (58603, 12), (1, 1)]) {
        final list = scheduleInstallments(
          mode: InstallmentInputMode.total,
          amount: Money(cents),
          count: n,
          firstCycle: const YearMonth(2026, 1),
        );
        expect(installmentsTotal(list).cents, cents,
            reason: '$cents em ${n}x deve somar exato');
      }
    });
  });

  group('scheduleInstallments — modo por parcela', () {
    test('12x de 48,82 reconstrói total 585,84', () {
      final list = scheduleInstallments(
        mode: InstallmentInputMode.perInstallment,
        amount: const Money(4882),
        count: 12,
        firstCycle: const YearMonth(2026, 6),
      );
      expect(list.length, 12);
      expect(list.every((i) => i.amount.cents == 4882), true);
      expect(installmentsTotal(list).cents, 58584);
    });
  });

  group('ciclos', () {
    test('sequenciais com virada de ano', () {
      final list = scheduleInstallments(
        mode: InstallmentInputMode.total,
        amount: const Money(30000),
        count: 4,
        firstCycle: const YearMonth(2026, 11),
      );
      expect(list.map((i) => i.cycle), const [
        YearMonth(2026, 11),
        YearMonth(2026, 12),
        YearMonth(2027, 1),
        YearMonth(2027, 2),
      ]);
      expect(list.map((i) => i.number), [1, 2, 3, 4]);
    });

    test('1x = à vista, parcela única no primeiro ciclo', () {
      final list = scheduleInstallments(
        mode: InstallmentInputMode.total,
        amount: const Money(4882),
        count: 1,
        firstCycle: const YearMonth(2026, 6),
      );
      expect(list.single.amount.cents, 4882);
      expect(list.single.cycle, const YearMonth(2026, 6));
    });
  });
}
