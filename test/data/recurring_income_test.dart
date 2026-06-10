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
  late int categoryId;
  late int personId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRepository(db);
    categoryId = (await repo.watchCategories().first).first.id;
    personId = (await repo.watchPersons().first).first.id;
  });
  tearDown(() => db.close());

  group('renda', () {
    test('default aplica a todos os ciclos; override prevalece no dele',
        () async {
      await repo.setDefaultIncome(const Money(520000));

      const june = YearMonth(2026, 6);
      const july = YearMonth(2026, 7);
      expect((await repo.watchIncome(june).first).cents, 520000);
      expect((await repo.watchIncome(july).first).cents, 520000);

      await repo.setIncomeOverride(june, const Money(570000));
      expect((await repo.watchIncome(june).first).cents, 570000);
      expect((await repo.watchIncome(july).first).cents, 520000); // intacto

      await repo.clearIncomeOverride(june);
      expect((await repo.watchIncome(june).first).cents, 520000);
    });
  });

  group('recorrentes', () {
    Future<int> addTemplate({String description = 'Aluguel'}) =>
        repo.upsertRecurringTemplate(
          description: description,
          categoryId: categoryId,
          sourceType: SourceType.account,
          sourceId: 1,
          defaultAmount: const Money(125000),
          dueDay: 5,
          personId: personId,
          startCycle: const YearMonth(2026, 1),
        );

    test('CRUD de template persiste', () async {
      final id = await addTemplate();
      var templates = await repo.watchRecurringTemplates().first;
      expect(templates.single.description, 'Aluguel');
      expect(templates.single.endCycle, isNull);

      await repo.upsertRecurringTemplate(
        id: id,
        description: 'Aluguel novo',
        categoryId: categoryId,
        sourceType: SourceType.account,
        sourceId: 1,
        defaultAmount: const Money(135000),
        dueDay: 5,
        personId: personId,
        startCycle: const YearMonth(2026, 1),
        endCycle: const YearMonth(2027, 12),
      );
      templates = await repo.watchRecurringTemplates().first;
      expect(templates.single.defaultAmount.cents, 135000);
      expect(templates.single.endCycle, const YearMonth(2027, 12));

      await repo.deleteRecurringTemplate(id);
      expect(await repo.watchRecurringTemplates().first, isEmpty);
    });

    test('override por ciclo não vaza pros outros ciclos', () async {
      final id = await addTemplate(description: 'Energia');
      const june = YearMonth(2026, 6);

      await repo.setRecurringOverride(id, june, const Money(19900));
      expect(await repo.watchRecurringOverrides(june).first,
          {id: const Money(19900)});
      expect(
          await repo.watchRecurringOverrides(const YearMonth(2026, 7)).first,
          isEmpty);

      await repo.clearRecurringOverride(id, june);
      expect(await repo.watchRecurringOverrides(june).first, isEmpty);
    });

    test('deletar template limpa os overrides juntos', () async {
      final id = await addTemplate();
      const june = YearMonth(2026, 6);
      await repo.setRecurringOverride(id, june, const Money(100));

      await repo.deleteRecurringTemplate(id);
      expect(await repo.watchRecurringOverrides(june).first, isEmpty);
    });
  });
}
