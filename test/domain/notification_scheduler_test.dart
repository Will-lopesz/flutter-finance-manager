import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/notification_scheduler.dart';

void main() {
  const cycle = YearMonth(2026, 6);
  const names = {2: 'Ana', 3: 'Bruno'};

  test('dispara às 09:00 de payday − dias, com payload por pessoa', () {
    final reminder = buildCycleReminder(
      cycle: cycle,
      receivables: {2: const Money(52000), 3: const Money(8000)},
      personNames: names,
      payday: 16,
      reminderDaysBefore: 3,
      now: DateTime(2026, 6, 1),
    );
    expect(reminder, isNotNull);
    expect(reminder!.fireAt, DateTime(2026, 6, 13, 9));
    expect(reminder.body, contains('Ana'));
    expect(reminder.body, contains('Bruno'));
    expect(reminder.body, contains('16'));
  });

  test('sem a-receber -> null', () {
    final reminder = buildCycleReminder(
      cycle: cycle,
      receivables: const {},
      personNames: names,
      payday: 16,
      reminderDaysBefore: 3,
      now: DateTime(2026, 6, 1),
    );
    expect(reminder, isNull);
  });

  test('data no passado -> null (não agenda pra trás)', () {
    final reminder = buildCycleReminder(
      cycle: cycle,
      receivables: {2: const Money(100)},
      personNames: names,
      payday: 16,
      reminderDaysBefore: 3,
      now: DateTime(2026, 6, 14), // 13/jun já passou
    );
    expect(reminder, isNull);
  });

  test('mudar dias de antecedência muda a data', () {
    final reminder = buildCycleReminder(
      cycle: cycle,
      receivables: {2: const Money(100)},
      personNames: names,
      payday: 16,
      reminderDaysBefore: 7,
      now: DateTime(2026, 6, 1),
    );
    expect(reminder!.fireAt, DateTime(2026, 6, 9, 9));
  });
}
