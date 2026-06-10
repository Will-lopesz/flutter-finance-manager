import '../core/cycle.dart';

/// Resultado de resolver uma compra de cartão contra o ciclo de faturamento.
class BillingCycleResolution {
  /// Mês da fatura (rotulada pelo mês em que ela FECHA).
  final YearMonth statementMonth;

  /// Data efetiva de fechamento (dia clampado pro fim do mês se preciso).
  final DateTime closingDate;

  /// Data de vencimento (primeira ocorrência do dueDay >= fechamento).
  final DateTime dueDate;

  /// Ciclo de orçamento que paga esta fatura (= qual salário banca).
  final YearMonth cycle;

  const BillingCycleResolution({
    required this.statementMonth,
    required this.closingDate,
    required this.dueDate,
    required this.cycle,
  });
}

/// Último dia do mês (DateTime(y, m+1, 0) = dia 0 do mês seguinte).
int _lastDayOfMonth(int year, int month) => DateTime(year, month + 1, 0).day;

/// Dia clampado pro tamanho real do mês (fechamento 31 em fev -> 28/29).
DateTime _clampedDate(int year, int month, int day) =>
    DateTime(year, month, day > _lastDayOfMonth(year, month) ? _lastDayOfMonth(year, month) : day);

/// Coração do app — regra validada com o usuário (PRD):
///
/// 1. **Fechamento decide a fatura**: compra até o dia de fechamento
///    (inclusive) cai na fatura que fecha neste mês; depois, na próxima.
/// 2. **Vencimento decide o ciclo**: a fatura é paga pelo salário do ciclo
///    em que cai seu vencimento (`cycleForDueDate`).
///
/// Casos reais: fecha 15/vence 20/mai -> ciclo Maio; compra 16/mai num cartão
/// que fechou dia 15 -> fatura de jun, vence 20/jun -> ciclo Junho.
BillingCycleResolution resolveBillingCycle({
  required DateTime purchaseDate,
  required int closingDay,
  required int dueDay,
  required int payday,
}) {
  assert(closingDay >= 1 && closingDay <= 31);
  assert(dueDay >= 1 && dueDay <= 31);

  // Fechamento efetivo no mês da compra (clampado p/ mês curto).
  final closingThisMonth =
      _clampedDate(purchaseDate.year, purchaseDate.month, closingDay);

  // Compra <= fechamento -> fatura fecha neste mês; senão, no próximo.
  final purchaseMonth = YearMonth(purchaseDate.year, purchaseDate.month);
  final statementMonth = purchaseDate.day <= closingThisMonth.day
      ? purchaseMonth
      : purchaseMonth.next;

  final closingDate =
      _clampedDate(statementMonth.year, statementMonth.month, closingDay);

  // Vencimento = primeira ocorrência do dueDay no fechamento ou depois.
  // (fecha 16/vence 16 -> mesmo dia; fecha 28/vence 8 -> mês seguinte)
  final dueMonth =
      dueDay >= closingDate.day ? statementMonth : statementMonth.next;
  final dueDate = _clampedDate(dueMonth.year, dueMonth.month, dueDay);

  return BillingCycleResolution(
    statementMonth: statementMonth,
    closingDate: closingDate,
    dueDate: dueDate,
    cycle: cycleForDueDate(dueDate, payday: payday),
  );
}
