import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/domain/billing_cycle_resolver.dart';

void main() {
  // Testes de tabela: casos reais do usuário primeiro, bordas depois.
  group('resolveBillingCycle (payday 16)', () {
    test('caso real: fecha 15, vence 20 — compra antes do fechamento', () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 5, 10),
        closingDay: 15,
        dueDay: 20,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2026, 5));
      expect(r.dueDate, DateTime(2026, 5, 20));
      expect(r.cycle, const YearMonth(2026, 5)); // pago com salário de 16/mai
    });

    test('caso real: compra 16/mai num cartão que fechou dia 15 -> ciclo jun',
        () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 5, 16),
        closingDay: 15,
        dueDay: 20,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2026, 6));
      expect(r.dueDate, DateTime(2026, 6, 20));
      expect(r.cycle, const YearMonth(2026, 6));
    });

    test('caso real: fecha 16, vence 16 (paga no dia que recebe)', () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 5, 16),
        closingDay: 16,
        dueDay: 16,
        payday: 16,
      );
      // compra no próprio dia 16 ainda entra (<= fechamento)
      expect(r.statementMonth, const YearMonth(2026, 5));
      expect(r.dueDate, DateTime(2026, 5, 16));
      expect(r.cycle, const YearMonth(2026, 5));
    });

    test('vencimento antes do fechamento -> vence no mês seguinte', () {
      // fecha 28, vence 8: fatura de abril vence 8 de maio
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 4, 10),
        closingDay: 28,
        dueDay: 8,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2026, 4));
      expect(r.dueDate, DateTime(2026, 5, 8));
      // vence dia 8 < payday 16 -> pago pelo salário de 16/abr
      expect(r.cycle, const YearMonth(2026, 4));
    });

    test('virada de ano: compra em dezembro depois do fechamento', () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 12, 20),
        closingDay: 15,
        dueDay: 20,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2027, 1));
      expect(r.dueDate, DateTime(2027, 1, 20));
      expect(r.cycle, const YearMonth(2027, 1));
    });

    test('fechamento dia 31 em fevereiro -> clampa pro último dia', () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 2, 27),
        closingDay: 31,
        dueDay: 10,
        payday: 16,
      );
      expect(r.closingDate, DateTime(2026, 2, 28)); // 2026 não é bissexto
      expect(r.statementMonth, const YearMonth(2026, 2));
      expect(r.dueDate, DateTime(2026, 3, 10));
      expect(r.cycle, const YearMonth(2026, 2)); // dia 10 < 16 -> ciclo fev
    });

    test('compra exatamente no dia do fechamento entra na fatura corrente',
        () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 5, 15),
        closingDay: 15,
        dueDay: 20,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2026, 5));
    });

    test('compra um dia após o fechamento vai pra próxima fatura', () {
      final r = resolveBillingCycle(
        purchaseDate: DateTime(2026, 1, 17),
        closingDay: 16,
        dueDay: 16,
        payday: 16,
      );
      expect(r.statementMonth, const YearMonth(2026, 2));
      expect(r.dueDate, DateTime(2026, 2, 16));
      expect(r.cycle, const YearMonth(2026, 2));
    });
  });
}
