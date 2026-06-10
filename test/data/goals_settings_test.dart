import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';
import 'package:manager/domain/models/transaction.dart';

void main() {
  late AppDatabase db;
  late DriftRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRepository(db);
  });
  tearDown(() => db.close());

  group('settings de metas — defaults e round-trip', () {
    test('banco novo semeia os defaults das metas', () async {
      final s = await repo.getSettings();
      expect(s.savingsTargetPct, 0.20);
      expect(s.fixedCapPct, 0.50);
      expect(s.dailyTargetPct, 0.30);
      expect(s.milestoneMultiple, 6);
      expect(s.goalMultiple, 93);
      expect(s.investedBase.cents, 0);
      expect(s.investedAnchor, isNull);
    });

    test('updateGoalSettings persiste só os campos passados', () async {
      await repo.updateGoalSettings(
        savingsTargetPct: 0.25,
        investedBase: const Money(1500000),
        anchor: const YearMonth(2026, 1),
      );
      final s = await repo.getSettings();
      expect(s.savingsTargetPct, 0.25);
      expect(s.fixedCapPct, 0.50); // intacto
      expect(s.investedBase.cents, 1500000);
      expect(s.investedAnchor, const YearMonth(2026, 1));
    });

    test('clearAnchor zera a âncora', () async {
      await repo.updateGoalSettings(anchor: const YearMonth(2026, 1));
      await repo.updateGoalSettings(clearAnchor: true);
      final s = await repo.getSettings();
      expect(s.investedAnchor, isNull);
    });
  });

  group('savingsCountsToGoal — round-trip', () {
    test('default true quando omitido (lançamento)', () async {
      await repo.upsertTransaction(
        amount: const Money(10000),
        sourceType: SourceType.account,
        sourceId: 1,
        categoryId: 1,
        description: 'aporte',
        personId: 1,
        date: DateTime(2026, 6, 20),
        isSavings: true,
      );
      final tx = (await repo.watchTransactions().first).single;
      expect(tx.savingsCountsToGoal, isTrue);
    });

    test('grava e lê false (lançamento de outro motivo)', () async {
      await repo.upsertTransaction(
        amount: const Money(10000),
        sourceType: SourceType.account,
        sourceId: 1,
        categoryId: 1,
        description: 'reserva viagem',
        personId: 1,
        date: DateTime(2026, 6, 20),
        isSavings: true,
        savingsCountsToGoal: false,
      );
      final tx = (await repo.watchTransactions().first).single;
      expect(tx.savingsCountsToGoal, isFalse);
    });

    test('recorrente preserva a flag', () async {
      await repo.upsertRecurringTemplate(
        description: 'Caixinha',
        categoryId: 1,
        sourceType: SourceType.account,
        sourceId: 1,
        defaultAmount: const Money(70000),
        dueDay: 20,
        personId: 1,
        startCycle: const YearMonth(2026, 1),
        isSavings: true,
        savingsCountsToGoal: false,
      );
      final tpl = (await repo.watchRecurringTemplates().first).single;
      expect(tpl.savingsCountsToGoal, isFalse);
    });
  });
}
