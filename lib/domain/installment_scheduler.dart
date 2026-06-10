import '../core/cycle.dart';
import '../core/money.dart';

/// Como o usuário informou o valor da compra parcelada: total da compra ou
/// valor de cada parcela (o app calcula o outro — user story 11).
enum InstallmentInputMode { total, perInstallment }

/// Uma parcela projetada: número (1-based), ciclo em que cai e valor.
class Installment {
  final int number;
  final YearMonth cycle;
  final Money amount;

  const Installment({
    required this.number,
    required this.cycle,
    required this.amount,
  });
}

/// Distribui uma compra parcelada nos ciclos. Regras:
/// - Modo `total`: total ÷ n; o resíduo de centavos vai TODO na 1ª parcela,
///   pra soma fechar exata (ex: 100,00 em 3x -> 33,34 + 33,33 + 33,33).
/// - Modo `perInstallment`: cada parcela vale o informado; total = n × valor.
/// - Ciclos sequenciais a partir de [firstCycle] (virada de ano inclusa).
/// - n = 1 -> à vista (uma "parcela" única no firstCycle).
///
/// As parcelas são SEMPRE derivadas (nunca materializadas em banco) — editar
/// a compra recalcula tudo de graça, fonte única de verdade.
List<Installment> scheduleInstallments({
  required InstallmentInputMode mode,
  required Money amount,
  required int count,
  required YearMonth firstCycle,
}) {
  assert(count >= 1, 'count deve ser >= 1');
  assert(!amount.isNegative, 'amount não pode ser negativo');

  final Money total;
  final Money base;
  final Money first;

  switch (mode) {
    case InstallmentInputMode.total:
      total = amount;
      base = Money(total.cents ~/ count);
      // resíduo concentrado na 1ª parcela
      first = Money(total.cents - base.cents * (count - 1));
    case InstallmentInputMode.perInstallment:
      base = amount;
      first = amount;
      total = Money(amount.cents * count);
  }

  return [
    for (var i = 0; i < count; i++)
      Installment(
        number: i + 1,
        cycle: firstCycle.plusMonths(i),
        amount: i == 0 ? first : base,
      ),
  ];
}

/// Total reconstruído de uma lista de parcelas (soma exata em centavos).
Money installmentsTotal(List<Installment> installments) =>
    sumMoney(installments.map((i) => i.amount));
