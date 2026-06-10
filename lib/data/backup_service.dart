import 'dart:convert';

import 'database.dart';

/// Backup manual local (proteção enquanto não há nuvem):
/// - export: TODO o banco -> JSON versionado (`schemaVersion` p/ migração
///   futura); valores monetários permanecem int centavos — exatos.
/// - import: estratégia **substituir tudo** (confirmação destrutiva fica na
///   UI) — mais simples e previsível que merge (decisão do PRD).
/// Round-trip coberto por teste com banco em memória.
class BackupService {
  final AppDatabase db;
  BackupService(this.db);

  static const formatVersion = 1;

  Future<String> exportJson() async {
    final data = <String, dynamic>{
      'format': 'meu-bolso-backup',
      'formatVersion': formatVersion,
      'schemaVersion': db.schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'tables': {
        'settings': [
          for (final r in await db.select(db.settingsTable).get()) r.toJson()
        ],
        'creditCards': [
          for (final r in await db.select(db.creditCardsTable).get())
            r.toJson()
        ],
        'accounts': [
          for (final r in await db.select(db.accountsTable).get()) r.toJson()
        ],
        'categories': [
          for (final r in await db.select(db.categoriesTable).get())
            r.toJson()
        ],
        'persons': [
          for (final r in await db.select(db.personsTable).get()) r.toJson()
        ],
        'transactions': [
          for (final r in await db.select(db.transactionsTable).get())
            r.toJson()
        ],
        'invoiceOverrides': [
          for (final r in await db.select(db.invoiceOverridesTable).get())
            r.toJson()
        ],
        'recurringTemplates': [
          for (final r in await db.select(db.recurringTemplatesTable).get())
            r.toJson()
        ],
        'recurringOverrides': [
          for (final r in await db.select(db.recurringOverridesTable).get())
            r.toJson()
        ],
        'incomeOverrides': [
          for (final r in await db.select(db.incomeOverridesTable).get())
            r.toJson()
        ],
        'invoicePayments': [
          for (final r in await db.select(db.invoicePaymentsTable).get())
            r.toJson()
        ],
        'receivableSettlements': [
          for (final r
              in await db.select(db.receivableSettlementsTable).get())
            r.toJson()
        ],
        'overdueItems': [
          for (final r in await db.select(db.overdueItemsTable).get())
            r.toJson()
        ],
      },
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  /// Substitui TODO o estado pelo backup. Lança [FormatException] se o
  /// arquivo não for um backup válido.
  Future<void> importJson(String jsonString) async {
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (_) {
      throw const FormatException('Arquivo não é um JSON válido');
    }
    if (data['format'] != 'meu-bolso-backup') {
      throw const FormatException('Arquivo não é um backup do Meu Bolso');
    }
    final tables = data['tables'] as Map<String, dynamic>;
    // Backups gerados por versões antigas do app (schema < 11) não têm as
    // colunas adicionadas depois. fromJson exige todas as não-nuláveis, então
    // preenchemos os defaults aqui — o JSON antigo importa sem quebrar. Colunas
    // nuláveis ausentes já viram null no fromJson, não precisam entrar aqui.
    const tableDefaults = <String, Map<String, dynamic>>{
      'settings': {
        'defaultIncomeCents': 0,
        'onboardingDone': false,
        'savingsTargetPct': 0.20,
        'fixedCapPct': 0.50,
        'dailyTargetPct': 0.30,
        'milestoneMultiple': 6,
        'goalMultiple': 93,
        'investedBaseCents': 0,
      },
      'transactions': {
        'isSavings': false,
        'savingsCountsToGoal': true,
      },
      'recurringTemplates': {
        'isSavings': false,
        'savingsCountsToGoal': true,
      },
    };
    List<Map<String, dynamic>> rows(String key) {
      final defaults = tableDefaults[key];
      return [
        for (final r in (tables[key] as List? ?? []))
          // valores do backup sobrescrevem os defaults; chaves ausentes herdam.
          {...?defaults, ...(r as Map<String, dynamic>)}
      ];
    }

    await db.transaction(() async {
      // limpa tudo (ordem inversa das FKs)
      await db.delete(db.overdueItemsTable).go();
      await db.delete(db.receivableSettlementsTable).go();
      await db.delete(db.invoicePaymentsTable).go();
      await db.delete(db.incomeOverridesTable).go();
      await db.delete(db.recurringOverridesTable).go();
      await db.delete(db.recurringTemplatesTable).go();
      await db.delete(db.invoiceOverridesTable).go();
      await db.delete(db.transactionsTable).go();
      await db.delete(db.personsTable).go();
      await db.delete(db.categoriesTable).go();
      await db.delete(db.accountsTable).go();
      await db.delete(db.creditCardsTable).go();
      await db.delete(db.settingsTable).go();

      // restaura (ordem direta das FKs)
      for (final r in rows('settings')) {
        await db
            .into(db.settingsTable)
            .insert(SettingsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('creditCards')) {
        await db
            .into(db.creditCardsTable)
            .insert(CreditCardsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('accounts')) {
        await db
            .into(db.accountsTable)
            .insert(AccountsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('categories')) {
        await db
            .into(db.categoriesTable)
            .insert(CategoriesTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('persons')) {
        await db
            .into(db.personsTable)
            .insert(PersonsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('transactions')) {
        await db
            .into(db.transactionsTable)
            .insert(TransactionsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('invoiceOverrides')) {
        await db.into(db.invoiceOverridesTable).insert(
            InvoiceOverridesTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('recurringTemplates')) {
        await db.into(db.recurringTemplatesTable).insert(
            RecurringTemplatesTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('recurringOverrides')) {
        await db.into(db.recurringOverridesTable).insert(
            RecurringOverridesTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('incomeOverrides')) {
        await db.into(db.incomeOverridesTable).insert(
            IncomeOverridesTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('invoicePayments')) {
        await db.into(db.invoicePaymentsTable).insert(
            InvoicePaymentsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('receivableSettlements')) {
        await db.into(db.receivableSettlementsTable).insert(
            ReceivableSettlementsTableData.fromJson(r).toCompanion(false));
      }
      for (final r in rows('overdueItems')) {
        await db
            .into(db.overdueItemsTable)
            .insert(OverdueItemsTableData.fromJson(r).toCompanion(false));
      }
    });
  }
}
