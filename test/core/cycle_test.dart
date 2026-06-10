import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';

void main() {
  group('YearMonth', () {
    test('next/previous viram o ano', () {
      expect(const YearMonth(2026, 12).next, const YearMonth(2027, 1));
      expect(const YearMonth(2026, 1).previous, const YearMonth(2025, 12));
    });

    test('plusMonths positivo e negativo', () {
      expect(const YearMonth(2026, 5).plusMonths(12), const YearMonth(2027, 5));
      expect(const YearMonth(2026, 1).plusMonths(-2), const YearMonth(2025, 11));
      expect(const YearMonth(2026, 5).plusMonths(0), const YearMonth(2026, 5));
    });

    test('ordenação', () {
      expect(const YearMonth(2026, 5).compareTo(const YearMonth(2026, 6)) < 0, true);
      expect(const YearMonth(2027, 1).compareTo(const YearMonth(2026, 12)) > 0, true);
    });
  });

  group('cycleForDueDate (dia de pagamento = 16)', () {
    test('vencimento >= dia 16 -> ciclo do mês do vencimento', () {
      // cartão fecha 15, vence 20/mai -> paga com salário de 16/mai
      expect(cycleForDueDate(DateTime(2026, 5, 20), payday: 16),
          const YearMonth(2026, 5));
    });

    test('vencimento < dia 16 -> ciclo do mês anterior', () {
      // conta da casa vence 05/jun -> reservada do salário de 16/mai
      expect(cycleForDueDate(DateTime(2026, 6, 5), payday: 16),
          const YearMonth(2026, 5));
    });

    test('vencimento exatamente no dia 16 -> ciclo do próprio mês', () {
      expect(cycleForDueDate(DateTime(2026, 5, 16), payday: 16),
          const YearMonth(2026, 5));
    });

    test('virada de ano: vence 05/jan -> ciclo dezembro anterior', () {
      expect(cycleForDueDate(DateTime(2026, 1, 5), payday: 16),
          const YearMonth(2025, 12));
    });
  });

  group('windowForCycle', () {
    test('ciclo Maio = [16/mai, 16/jun)', () {
      final w = windowForCycle(const YearMonth(2026, 5), payday: 16);
      expect(w.start, DateTime(2026, 5, 16));
      expect(w.endExclusive, DateTime(2026, 6, 16));
    });

    test('contains respeita os limites', () {
      final w = windowForCycle(const YearMonth(2026, 5), payday: 16);
      expect(w.contains(DateTime(2026, 5, 16)), true); // início inclusivo
      expect(w.contains(DateTime(2026, 6, 5)), true); // conta da casa
      expect(w.contains(DateTime(2026, 6, 16)), false); // fim exclusivo
      expect(w.contains(DateTime(2026, 5, 15)), false);
    });
  });
}
