import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/money.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';
import 'package:manager/domain/models/transaction.dart';

void main() {
  late AppDatabase db;
  late DriftRepository repo;
  late int categoryId;
  late int personId;
  late int cardId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRepository(db);
    categoryId = (await repo.watchCategories().first).first.id;
    personId = (await repo.watchPersons().first).first.id;
    cardId = await repo.upsertCard(name: 'Nu', closingDay: 16, dueDay: 16);
  });
  tearDown(() => db.close());

  test('lançamento à vista persiste com todos os campos', () async {
    await repo.upsertTransaction(
      amount: const Money(4882),
      sourceType: SourceType.card,
      sourceId: cardId,
      categoryId: categoryId,
      description: 'Havan',
      personId: personId,
      date: DateTime(2026, 6, 1),
    );

    final txs = await repo.watchTransactions().first;
    final tx = txs.single;
    expect(tx.amount.cents, 4882);
    expect(tx.sourceType, SourceType.card);
    expect(tx.sourceId, cardId);
    expect(tx.description, 'Havan');
    expect(tx.installmentCount, 1);
  });

  test('editar e excluir lançamento', () async {
    final id = await repo.upsertTransaction(
      amount: const Money(1000),
      sourceType: SourceType.account,
      sourceId: 1,
      categoryId: categoryId,
      description: 'pix',
      personId: personId,
      date: DateTime(2026, 6, 2),
    );

    await repo.upsertTransaction(
      id: id,
      amount: const Money(1500),
      sourceType: SourceType.account,
      sourceId: 1,
      categoryId: categoryId,
      description: 'pix corrigido',
      personId: personId,
      date: DateTime(2026, 6, 2),
    );
    var txs = await repo.watchTransactions().first;
    expect(txs.single.amount.cents, 1500);
    expect(txs.single.description, 'pix corrigido');

    await repo.deleteTransaction(id);
    txs = await repo.watchTransactions().first;
    expect(txs, isEmpty);
  });

  test('lista ordena por data desc', () async {
    for (final (desc, day) in [('antiga', 1), ('nova', 10), ('média', 5)]) {
      await repo.upsertTransaction(
        amount: const Money(100),
        sourceType: SourceType.card,
        sourceId: cardId,
        categoryId: categoryId,
        description: desc,
        personId: personId,
        date: DateTime(2026, 6, day),
      );
    }
    final txs = await repo.watchTransactions().first;
    expect(txs.map((t) => t.description), ['nova', 'média', 'antiga']);
  });

  group('tryParseBrl', () {
    test('formatos aceitos', () {
      expect(tryParseBrl('48,82')!.cents, 4882);
      expect(tryParseBrl('1.234,56')!.cents, 123456);
      expect(tryParseBrl('R\$ 48')!.cents, 4800);
      expect(tryParseBrl('48')!.cents, 4800);
    });

    test('inválidos retornam null', () {
      expect(tryParseBrl(''), isNull);
      expect(tryParseBrl('abc'), isNull);
      expect(tryParseBrl('-5'), isNull);
    });
  });
}
