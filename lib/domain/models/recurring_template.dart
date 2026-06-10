import '../../core/cycle.dart';
import '../../core/money.dart';
import 'transaction.dart';

/// Template de conta recorrente: aluguel, água, impostos, assinatura,
/// financiamento (com fim) e aporte de poupança (isSavings).
///
/// - `endCycle == null` -> cobra pra sempre (até o usuário encerrar).
/// - `endCycle != null` -> financiamento/parcelamento: some sozinho depois.
/// - `dueDay` mapeia a conta ao ciclo certo (regra do payday): conta que
///   vence dia 5 cai no ciclo do salário anterior.
/// - `isSavings` -> abate do "posso gastar" como poupança (fatia 7).
class RecurringTemplate {
  final int id;
  final String description;
  final int categoryId;
  final SourceType sourceType;
  final int sourceId;
  final Money defaultAmount;
  final int dueDay; // 1..31
  final int personId;
  final YearMonth startCycle;
  final YearMonth? endCycle;
  final bool isSavings;

  /// Só relevante quando [isSavings]: marca se este aporte recorrente soma no
  /// pote das metas de patrimônio (6×/93× salário). Reservas de outro motivo
  /// ficam `false`.
  final bool savingsCountsToGoal;

  const RecurringTemplate({
    required this.id,
    required this.description,
    required this.categoryId,
    required this.sourceType,
    required this.sourceId,
    required this.defaultAmount,
    required this.dueDay,
    required this.personId,
    required this.startCycle,
    this.endCycle,
    this.isSavings = false,
    this.savingsCountsToGoal = true,
  });

  bool isActiveIn(YearMonth cycle) {
    if (cycle.compareTo(startCycle) < 0) return false;
    final end = endCycle;
    return end == null || cycle.compareTo(end) <= 0;
  }
}
