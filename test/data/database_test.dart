import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('banco abre e semeia settings com dia de pagamento default', () async {
    final s = await db.getSettings();
    expect(s.payday, 5);
    expect(s.reminderDaysBefore, 3);
  });

  test('DriftRepository mapeia settings pro domínio', () async {
    final repo = DriftRepository(db);
    final s = await repo.getSettings();
    expect(s.payday, 5);
  });

  group('cartões (fatia 1)', () {
    test('insert -> aparece na lista ordenada por nome', () async {
      final repo = DriftRepository(db);
      await repo.upsertCard(name: 'PicPay', closingDay: 10, dueDay: 20);
      await repo.upsertCard(name: 'Nu', closingDay: 16, dueDay: 16);

      final cards = await repo.watchCards().first;
      expect(cards.map((c) => c.name), ['Nu', 'PicPay']);
      expect(cards.first.closingDay, 16);
      expect(cards.first.dueDay, 16);
    });

    test('update preserva id e troca campos', () async {
      final repo = DriftRepository(db);
      final id = await repo.upsertCard(name: 'Nu', closingDay: 15, dueDay: 16);
      await repo.upsertCard(id: id, name: 'Nu PF', closingDay: 16, dueDay: 16);

      final cards = await repo.watchCards().first;
      expect(cards.single.id, id);
      expect(cards.single.name, 'Nu PF');
      expect(cards.single.closingDay, 16);
    });

    test('delete remove da lista', () async {
      final repo = DriftRepository(db);
      final id = await repo.upsertCard(name: 'Inter', closingDay: 1, dueDay: 8);
      await repo.deleteCard(id);

      final cards = await repo.watchCards().first;
      expect(cards, isEmpty);
    });

    test('CHECK do banco rejeita dia fora de 1-31', () async {
      // Bypassa o assert do repositório indo direto no Drift.
      expect(
        () => db.upsertCard(CreditCardsTableCompanion.insert(
            name: 'X', closingDay: 32, dueDay: 5)),
        throwsA(anything),
      );
    });
  });
}
