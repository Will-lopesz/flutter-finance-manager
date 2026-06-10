import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cycle.dart';
import '../../domain/notification_scheduler.dart';
import '../../domain/receivables_calculator.dart';
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import '../transactions/transactions_screen.dart';
import 'notification_service.dart';

final notificationServiceProvider =
    Provider<NotificationService>((ref) => NotificationService());

/// Reagenda os lembretes sempre que dados relevantes mudam: como este
/// provider `watch`a lançamentos/cartões/recorrentes/settings, qualquer
/// criação/edição reconstrói ele -> resync automático (critério da fatia 9).
/// Cobre o ciclo atual e o próximo.
final notificationSyncProvider = Provider<void>((ref) {
  final service = ref.watch(notificationServiceProvider);
  final settings = ref.watch(settingsProvider).value;
  final cards = ref.watch(cardsProvider).value;
  final transactions = ref.watch(transactionsProvider).value;
  final templates = ref.watch(recurringTemplatesProvider).value;
  final persons = ref.watch(personsProvider).value;
  if (settings == null ||
      cards == null ||
      transactions == null ||
      templates == null ||
      persons == null) {
    return; // ainda carregando — sem dados pra agendar
  }

  final now = DateTime.now();
  final current = currentCycle(now);
  final selfId = persons.where((p) => p.isSelf).firstOrNull?.id ?? -1;
  final personNames = {for (final p in persons) p.id: p.name};

  final reminders = <CycleReminder>[];
  for (final cycle in [current, current.next]) {
    final overrides =
        ref.watch(recurringOverridesProvider(cycle)).value ?? const {};
    final receivables = calculateReceivables(
      cycle: cycle,
      transactions: transactions,
      cards: cards,
      recurringTemplates: templates,
      recurringOverrides: overrides,
      payday: settings.payday,
      selfPersonId: selfId,
    );
    final reminder = buildCycleReminder(
      cycle: cycle,
      receivables: receivables,
      personNames: personNames,
      payday: settings.payday,
      reminderDaysBefore: settings.reminderDaysBefore,
      now: now,
    );
    if (reminder != null) reminders.add(reminder);
  }

  // fire-and-forget; erros do plugin não podem derrubar a UI
  // ignore: discarded_futures
  service.sync(reminders).catchError((_) {});
});
