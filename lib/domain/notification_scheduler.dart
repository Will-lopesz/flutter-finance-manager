import '../core/cycle.dart';
import '../core/format.dart';
import '../core/money.dart';

/// Lembrete calculado (puro) — a integração com o plugin fica na camada de
/// apresentação. MVP: UM resumo por ciclo, X dias antes do dia de pagamento
/// ("ciclo Maio: cobrar Ana R$520, Bruno R$80"), pra coletar da família antes
/// de pagar as faturas. Lembrete por-cartão = fase 2 (decisão da Q6).
class CycleReminder {
  final YearMonth cycle;
  final DateTime fireAt;
  final String title;
  final String body;

  const CycleReminder({
    required this.cycle,
    required this.fireAt,
    required this.title,
    required this.body,
  });
}

/// Monta o lembrete do ciclo. Regras:
/// - dispara às 09:00 de `payday − reminderDaysBefore` do mês do ciclo;
/// - sem a-receber no ciclo -> null (a dor é cobrar gente, não o payday);
/// - data já passada (vs [now]) -> null (não agenda no passado).
CycleReminder? buildCycleReminder({
  required YearMonth cycle,
  required Map<int, Money> receivables,
  required Map<int, String> personNames,
  required int payday,
  required int reminderDaysBefore,
  required DateTime now,
}) {
  if (receivables.isEmpty) return null;

  final paydayDate = DateTime(cycle.year, cycle.month, payday, 9);
  final fireAt = paydayDate.subtract(Duration(days: reminderDaysBefore));
  if (!fireAt.isAfter(now)) return null;

  final parts = [
    for (final entry in receivables.entries)
      '${personNames[entry.key] ?? '?'} ${formatBrl(entry.value)}',
  ];

  return CycleReminder(
    cycle: cycle,
    fireAt: fireAt,
    title: 'Cobranças do ciclo ${cycleTitle(cycle)}',
    body: 'Você recebe dia $payday. Cobrar: ${parts.join(', ')}.',
  );
}
