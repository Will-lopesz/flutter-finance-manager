import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/data/backup_service.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/drift_repository.dart';
import 'package:manager/domain/models/transaction.dart';

void main() {
  test('round-trip: export -> import em banco novo reconstrói o estado',
      () async {
    final source = AppDatabase(NativeDatabase.memory());
    final repo = DriftRepository(source);

    // monta um estado representativo
    final categoryId = (await repo.watchCategories().first).first.id;
    final juId = await repo.upsertPerson(name: 'Ana');
    final personIds = await repo.watchPersons().first;
    final cardId = await repo.upsertCard(name: 'Nu', closingDay: 15, dueDay: 20);
    await repo.upsertAccount(name: 'Nu Conta');
    await repo.setDefaultIncome(const Money(520000));
    await repo.upsertTransaction(
      amount: const Money(58584),
      sourceType: SourceType.card,
      sourceId: cardId,
      categoryId: categoryId,
      description: 'Havan',
      personId: juId,
      date: DateTime(2026, 6, 1),
      installmentCount: 12,
    );
    await repo.upsertRecurringTemplate(
      description: 'Aluguel',
      categoryId: categoryId,
      sourceType: SourceType.account,
      sourceId: 1,
      defaultAmount: const Money(125000),
      dueDay: 5,
      personId: personIds.first.id,
      startCycle: const YearMonth(2026, 1),
    );
    await repo.setInvoiceOverride(
        cardId, const YearMonth(2026, 6), const Money(99999));
    await repo.setInvoicePaid(cardId, const YearMonth(2026, 6), true);
    await repo.setReceived(juId, const YearMonth(2026, 6), true);
    await repo.upsertOverdueItem(
        description: 'Inversor', amount: const Money(43160), personId: juId);

    final json = await BackupService(source).exportJson();
    expect(json, contains('meu-bolso-backup'));

    // banco novo (com seeds default que serão substituídos)
    final target = AppDatabase(NativeDatabase.memory());
    final targetRepo = DriftRepository(target);
    await BackupService(target).importJson(json);

    // estado idêntico
    final settings = await targetRepo.getSettings();
    expect(settings.defaultIncome.cents, 520000);

    final cards = await targetRepo.watchCards().first;
    expect(cards.single.name, 'Nu');
    expect(cards.single.closingDay, 15);

    final txs = await targetRepo.watchTransactions().first;
    expect(txs.single.amount.cents, 58584); // centavos exatos
    expect(txs.single.installmentCount, 12);
    expect(txs.single.personId, juId);

    final templates = await targetRepo.watchRecurringTemplates().first;
    expect(templates.single.description, 'Aluguel');

    expect(
        await targetRepo
            .watchInvoiceOverride(cardId, const YearMonth(2026, 6))
            .first,
        const Money(99999));
    expect(
        await targetRepo.watchPaidCards(const YearMonth(2026, 6)).first,
        {cardId});
    expect(
        await targetRepo
            .watchSettledPersons(const YearMonth(2026, 6))
            .first,
        {juId});

    final overdue = await targetRepo.watchOverdueItems().first;
    expect(overdue.single.amount.cents, 43160);

    // import substituiu os seeds: mesmas pessoas do export, não duplicadas
    final persons = await targetRepo.watchPersons().first;
    expect(persons.length, personIds.length);

    await source.close();
    await target.close();
  });

  test('import de backup antigo (schema 10, sem colunas de metas) usa defaults',
      () async {
    // JSON como o app gerava antes das metas de renda: settings sem os
    // percentuais/múltiplos, transactions/recurring sem savingsCountsToGoal.
    const oldJson = '''
{
  "format": "meu-bolso-backup",
  "formatVersion": 1,
  "schemaVersion": 10,
  "tables": {
    "settings": [
      {"id": 0, "payday": 16, "reminderDaysBefore": 3,
       "defaultIncomeCents": 520000, "onboardingDone": true}
    ],
    "categories": [{"id": 1, "name": "Mercado"}],
    "persons": [{"id": 1, "name": "Eu", "isSelf": true}],
    "transactions": [
      {"id": 1, "amountCents": 1000, "sourceType": 1, "sourceId": 1,
       "categoryId": 1, "description": "X", "personId": 1,
       "date": "2026-06-01T00:00:00.000", "installmentCount": 1,
       "isSavings": false}
    ],
    "recurringTemplates": [
      {"id": 1, "description": "Aluguel", "categoryId": 1, "sourceType": 1,
       "sourceId": 1, "defaultAmountCents": 125000, "dueDay": 5,
       "personId": 1, "startYear": 2026, "startMonth": 1, "isSavings": false}
    ]
  }
}
''';

    final target = AppDatabase(NativeDatabase.memory());
    final repo = DriftRepository(target);
    await BackupService(target).importJson(oldJson);

    // dados antigos preservados
    final settings = await repo.getSettings();
    expect(settings.defaultIncome.cents, 520000);
    // colunas novas vieram dos defaults, sem quebrar o import
    final raw = await target.select(target.settingsTable).getSingle();
    expect(raw.savingsTargetPct, 0.20);
    expect(raw.goalMultiple, 93);
    expect(raw.investedBaseCents, 0);

    final tx = await target.select(target.transactionsTable).getSingle();
    expect(tx.savingsCountsToGoal, true);
    final tpl = await target.select(target.recurringTemplatesTable).getSingle();
    expect(tpl.savingsCountsToGoal, true);

    await target.close();
  });

  test('import rejeita arquivo que não é backup', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final service = BackupService(db);
    expect(() => service.importJson('{"foo": 1}'),
        throwsA(isA<FormatException>()));
    expect(() => service.importJson('not json'),
        throwsA(isA<FormatException>()));
    await db.close();
  });
}
