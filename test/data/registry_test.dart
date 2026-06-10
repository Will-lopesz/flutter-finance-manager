import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';

void main() {
  late AppDatabase db;
  late DriftRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRepository(db);
  });
  tearDown(() => db.close());

  group('seeds (fatia 2)', () {
    test('categorias pré-populadas no primeiro uso', () async {
      final categories = await repo.watchCategories().first;
      expect(categories, isNotEmpty);
      expect(categories.map((c) => c.name), contains('Mercado'));
      expect(categories.map((c) => c.name), contains('Contas Fixas'));
    });

    test('pessoa semeada: só Eu, com isSelf', () async {
      final persons = await repo.watchPersons().first;
      expect(persons.map((p) => p.name).toSet(), {'Eu'});
      expect(persons.single.isSelf, isTrue);
    });
  });

  group('contas', () {
    test('CRUD persiste', () async {
      final id = await repo.upsertAccount(name: 'Nubank Conta');
      await repo.upsertAccount(id: id, name: 'Nu Conta');
      var accounts = await repo.watchAccounts().first;
      expect(accounts.single.name, 'Nu Conta');

      await repo.deleteAccount(id);
      accounts = await repo.watchAccounts().first;
      expect(accounts, isEmpty);
    });
  });

  group('categorias', () {
    test('adicionar/renomear/remover', () async {
      final id = await repo.upsertCategory(name: 'Pets');
      await repo.upsertCategory(id: id, name: 'Pet Shop');
      final categories = await repo.watchCategories().first;
      expect(categories.map((c) => c.name), contains('Pet Shop'));

      await repo.deleteCategory(id);
      final after = await repo.watchCategories().first;
      expect(after.map((c) => c.name), isNot(contains('Pet Shop')));
    });
  });

  group('pessoas — invariante isSelf', () {
    test('excluir a pessoa isSelf falha', () async {
      final persons = await repo.watchPersons().first;
      final self = persons.firstWhere((p) => p.isSelf);
      expect(() => repo.deletePerson(self.id), throwsStateError);
    });

    test('setSelfPerson transfere a flag (sempre exatamente uma)', () async {
      final otherId = await repo.upsertPerson(name: 'Ana');

      await repo.setSelfPerson(otherId);
      final after = await repo.watchPersons().first;
      expect(after.where((p) => p.isSelf).map((p) => p.name), ['Ana']);
    });

    test('renomear pessoa não mexe na flag isSelf', () async {
      final persons = await repo.watchPersons().first;
      final self = persons.firstWhere((p) => p.isSelf);

      await repo.upsertPerson(id: self.id, name: 'Maria');
      final after = await repo.watchPersons().first;
      expect(after.where((p) => p.isSelf).map((p) => p.name), ['Maria']);
    });

    test('excluir não-self funciona', () async {
      final otherId = await repo.upsertPerson(name: 'Bruno');
      await repo.deletePerson(otherId);

      final after = await repo.watchPersons().first;
      expect(after.map((p) => p.name), isNot(contains('Bruno')));
    });
  });
}
