import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/money.dart';

void main() {
  group('Money', () {
    test('fromReais arredonda pra centavos', () {
      expect(Money.fromReais(48.82).cents, 4882);
      expect(Money.fromReais(0.1 + 0.2).cents, 30); // sem erro de float
    });

    test('soma e subtração em centavos', () {
      expect((const Money(4882) + const Money(118)).cents, 5000);
      expect((const Money(5000) - const Money(4882)).cents, 118);
    });

    test('sumMoney soma lista', () {
      expect(sumMoney([const Money(100), const Money(250), const Money(50)]).cents, 400);
      expect(sumMoney(<Money>[]).cents, 0);
    });

    test('flags', () {
      expect(const Money(0).isZero, true);
      expect(const Money(-1).isNegative, true);
    });
  });

  group('formatBrl', () {
    test('formata BRL', () {
      expect(formatBrl(const Money(4882)), 'R\$ 48,82');
      expect(formatBrl(const Money(123456)), 'R\$ 1.234,56');
      expect(formatBrl(const Money(0)), 'R\$ 0,00');
    });
  });
}
