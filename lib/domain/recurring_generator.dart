import '../core/cycle.dart';
import '../core/money.dart';
import 'models/recurring_template.dart';

/// Instância materializada de uma recorrente num ciclo específico.
class RecurringInstance {
  final RecurringTemplate template;
  final YearMonth cycle;

  /// Valor efetivo: override do ciclo se houver, senão o default do template.
  final Money amount;

  /// Data real de vencimento dentro da janela do ciclo.
  final DateTime dueDate;

  const RecurringInstance({
    required this.template,
    required this.cycle,
    required this.amount,
    required this.dueDate,
  });

  bool get isOverridden => amount != template.defaultAmount;
}

int _lastDayOfMonth(int year, int month) => DateTime(year, month + 1, 0).day;

/// Data de vencimento da recorrente dentro do ciclo: se `dueDay >= payday`,
/// vence no mês do ciclo; senão no mês seguinte (ainda dentro da janela
/// [payday, próximo payday) — ex: água dia 5 no ciclo de maio vence 05/jun).
DateTime dueDateInCycle(YearMonth cycle, int dueDay, {required int payday}) {
  final ym = dueDay >= payday ? cycle : cycle.next;
  final day = dueDay > _lastDayOfMonth(ym.year, ym.month)
      ? _lastDayOfMonth(ym.year, ym.month)
      : dueDay;
  return DateTime(ym.year, ym.month, day);
}

/// Materializa as recorrentes ativas de um ciclo. Financiamento (com
/// `endCycle`) some sozinho depois do fim; override de valor vale só pro
/// ciclo dele, sem tocar o template. Lógica pura.
List<RecurringInstance> generateRecurring({
  required YearMonth cycle,
  required List<RecurringTemplate> templates,
  required Map<int, Money> overrides, // templateId -> valor neste ciclo
  required int payday,
}) {
  return [
    for (final template in templates)
      if (template.isActiveIn(cycle))
        RecurringInstance(
          template: template,
          cycle: cycle,
          amount: overrides[template.id] ?? template.defaultAmount,
          dueDate: dueDateInCycle(cycle, template.dueDay, payday: payday),
        ),
  ];
}
