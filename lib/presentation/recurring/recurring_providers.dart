import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cycle.dart';
import '../../core/money.dart';
import '../../domain/models/recurring_template.dart';
import '../providers.dart';

final recurringTemplatesProvider = StreamProvider<List<RecurringTemplate>>(
  (ref) => ref.watch(repositoryProvider).watchRecurringTemplates(),
);

/// Overrides de valor por ciclo: templateId -> Money.
final recurringOverridesProvider =
    StreamProvider.family<Map<int, Money>, YearMonth>(
  (ref, cycle) =>
      ref.watch(repositoryProvider).watchRecurringOverrides(cycle),
);

/// Renda efetiva do ciclo (override ?? default).
final incomeProvider = StreamProvider.family<Money, YearMonth>(
  (ref, cycle) => ref.watch(repositoryProvider).watchIncome(cycle),
);
