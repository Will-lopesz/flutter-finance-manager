import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cycle.dart';
import '../../domain/goal_calculator.dart';
import '../../domain/month_projector.dart';
import '../../domain/repository.dart';
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import '../transactions/transactions_screen.dart';

/// GoalConfig derivado das settings (defaults vêm do próprio AppSettings).
GoalConfig goalConfigFrom(AppSettings s) => GoalConfig(
      savingsTargetPct: s.savingsTargetPct,
      fixedCapPct: s.fixedCapPct,
      dailyTargetPct: s.dailyTargetPct,
      milestoneMultiple: s.milestoneMultiple,
      goalMultiple: s.goalMultiple,
      investedBase: s.investedBase,
      investedAnchor: s.investedAnchor,
    );

/// Status das metas de um ciclo. Combina settings + dados e roda o
/// `goal_calculator` puro. Reativo a settings, lançamentos, recorrentes e
/// cartões. As metas usam `defaultIncome` (base estável), não a renda do ciclo.
final goalStatusProvider = Provider.family<GoalStatus?, YearMonth>((ref, cycle) {
  final settings = ref.watch(settingsProvider).value;
  final cards = ref.watch(cardsProvider).value ?? const [];
  final transactions = ref.watch(transactionsProvider).value ?? const [];
  final templates = ref.watch(recurringTemplatesProvider).value ?? const [];
  final overrides = ref.watch(recurringOverridesProvider(cycle)).value ?? {};
  final persons = ref.watch(personsProvider).value ?? const [];
  if (settings == null) return null;
  final selfId = persons.where((p) => p.isSelf).firstOrNull?.id ?? -1;

  final budget = projectCycle(
    cycle: cycle,
    income: settings.defaultIncome,
    cards: cards,
    transactions: transactions,
    recurringTemplates: templates,
    recurringOverrides: overrides,
    invoiceOverrides: const {},
    payday: settings.payday,
    selfPersonId: selfId,
  );

  return calculateGoals(
    currentCycle: cycle,
    defaultIncome: settings.defaultIncome,
    config: goalConfigFrom(settings),
    currentBudget: budget,
    cards: cards,
    transactions: transactions,
    recurringTemplates: templates,
    payday: settings.payday,
    selfPersonId: selfId,
  );
});
