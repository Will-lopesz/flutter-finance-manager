/// Unidade de tempo do app: NÃO é mês-calendário, é o **ciclo de pagamento**
/// ancorado no dia em que o usuário recebe (`payday`, default 16).
///
/// Ciclo "Maio" = janela [16/mai, 16/jun). É rotulado pelo mês do salário que
/// banca tudo que vence nessa janela. Toda agregação (posso gastar, fatura,
/// a-receber, recorrentes) opera sobre ciclos, não sobre meses do calendário.
library;

/// Ano-mês simples (o rótulo do ciclo = mês do salário). 1-based month.
class YearMonth implements Comparable<YearMonth> {
  final int year;
  final int month; // 1..12

  const YearMonth(this.year, this.month)
      : assert(month >= 1 && month <= 12, 'month deve ser 1..12');

  YearMonth get next => month == 12 ? YearMonth(year + 1, 1) : YearMonth(year, month + 1);
  YearMonth get previous => month == 1 ? YearMonth(year - 1, 12) : YearMonth(year, month - 1);

  /// Adiciona `n` meses (n pode ser negativo). Usado pra projetar parcelas.
  YearMonth plusMonths(int n) {
    final zero = year * 12 + (month - 1) + n;
    return YearMonth(zero ~/ 12, zero % 12 + 1);
  }

  @override
  int compareTo(YearMonth other) =>
      (year * 12 + month).compareTo(other.year * 12 + other.month);

  @override
  bool operator ==(Object other) =>
      other is YearMonth && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash(year, month);

  @override
  String toString() => '$year-${month.toString().padLeft(2, '0')}';
}

/// Janela de um ciclo: [start, endExclusive).
class CycleWindow {
  final DateTime start;
  final DateTime endExclusive;
  const CycleWindow(this.start, this.endExclusive);

  bool contains(DateTime date) =>
      !date.isBefore(start) && date.isBefore(endExclusive);
}

/// Ciclo "atual" pra abertura de telas: o **mês-calendário** de hoje.
/// É onde compras lançadas hoje normalmente caem (cartão fecha ~15/16) e
/// bate com o rótulo mental do usuário ("em junho abre junho").
/// NÃO confundir com [cycleForDueDate], que mapeia vencimento -> ciclo
/// pagador (essa regra continua valendo pra contas).
YearMonth currentCycle(DateTime now) => YearMonth(now.year, now.month);

/// Resolve em qual **ciclo de orçamento** um vencimento cai.
///
/// Regra (validada com o usuário): se `dueDate.day >= payday`, o vencimento é
/// pago pelo salário do próprio mês -> ciclo = mês do vencimento. Se
/// `< payday`, é pago pelo salário do mês anterior (a conta foi reservada) ->
/// ciclo = mês anterior.
///
/// Exemplos: vence 20/mai, payday 16 -> ciclo Maio. Vence 05/jun -> ciclo
/// Maio (reservado do salário de 16/mai).
YearMonth cycleForDueDate(DateTime dueDate, {required int payday}) {
  final ym = YearMonth(dueDate.year, dueDate.month);
  return dueDate.day >= payday ? ym : ym.previous;
}

/// Janela [início, fim) de um ciclo, ancorada no dia de pagamento.
/// Usa datas locais (sem fuso) — todas as datas do app são locais.
CycleWindow windowForCycle(YearMonth cycle, {required int payday}) {
  final start = DateTime(cycle.year, cycle.month, payday);
  final next = cycle.next;
  final end = DateTime(next.year, next.month, payday);
  return CycleWindow(start, end);
}
