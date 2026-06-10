import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/money.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';

void main() {
  late AppDatabase db;
  late DriftRepository repo;
  late int paiId;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRepository(db);
    paiId = await repo.upsertPerson(name: 'Bruno');
  });
  tearDown(() => db.close());

  test('CRUD + marcar recebido preserva histórico', () async {
    final id = await repo.upsertOverdueItem(
      description: 'Inversor',
      amount: const Money(43160),
      personId: paiId,
    );

    var items = await repo.watchOverdueItems().first;
    expect(items.single.isOpen, true);
    expect(items.single.amount.cents, 43160);

    // recebeu: sai do aberto mas NÃO deleta
    await repo.setOverdueReceived(id, DateTime(2026, 6, 10));
    items = await repo.watchOverdueItems().first;
    expect(items.single.isOpen, false);
    expect(items.single.receivedAt, DateTime(2026, 6, 10));

    // reabrir
    await repo.setOverdueReceived(id, null);
    items = await repo.watchOverdueItems().first;
    expect(items.single.isOpen, true);

    await repo.deleteOverdueItem(id);
    expect(await repo.watchOverdueItems().first, isEmpty);
  });
}
