import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

/// Settings global: linha única (id=0). Âncora do ciclo (`payday`) e default
/// de antecedência do lembrete. Demais tabelas entram nas próximas fatias.
class SettingsTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(0))();
  IntColumn get payday => integer().withDefault(const Constant(5))();
  IntColumn get reminderDaysBefore =>
      integer().withDefault(const Constant(3))();

  /// Renda mensal default (centavos). Override por ciclo em IncomeOverrides.
  IntColumn get defaultIncomeCents =>
      integer().withDefault(const Constant(0))();

  /// Onboarding concluído (não repetir o fluxo guiado).
  BoolColumn get onboardingDone =>
      boolean().withDefault(const Constant(false))();

  // ---- Metas de renda (só pra pessoa isSelf) ----

  /// Fração do salário que é meta de poupança mensal (default 20%).
  RealColumn get savingsTargetPct =>
      real().withDefault(const Constant(0.20))();

  /// Fração do salário que é teto de gastos fixos/recorrentes (default 50%).
  RealColumn get fixedCapPct => real().withDefault(const Constant(0.50))();

  /// Fração do salário que é orçamento de gastos do dia-a-dia (default 30%).
  RealColumn get dailyTargetPct => real().withDefault(const Constant(0.30))();

  /// Múltiplo do salário do marco intermediário do pote (default 6×).
  IntColumn get milestoneMultiple => integer().withDefault(const Constant(6))();

  /// Múltiplo do salário do objetivo final do pote (default 93×).
  IntColumn get goalMultiple => integer().withDefault(const Constant(93))();

  /// Saldo já guardado quando o usuário começou a acompanhar (centavos).
  IntColumn get investedBaseCents => integer().withDefault(const Constant(0))();

  /// Ciclo-âncora a partir do qual os aportes somam em cima do base (evita
  /// double-count do que já está dentro de [investedBaseCents]). Null = conta
  /// só a partir do ciclo atual.
  IntColumn get investedAnchorYear => integer().nullable()();
  IntColumn get investedAnchorMonth => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Templates de contas recorrentes (aluguel, contas, financiamento, poupança).
class RecurringTemplatesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get description => text().withLength(min: 1, max: 80)();
  IntColumn get categoryId => integer().references(CategoriesTable, #id)();
  IntColumn get sourceType => integer()();
  IntColumn get sourceId => integer()();
  IntColumn get defaultAmountCents => integer()();
  IntColumn get dueDay => integer()();
  IntColumn get personId => integer().references(PersonsTable, #id)();
  IntColumn get startYear => integer()();
  IntColumn get startMonth => integer()();
  IntColumn get endYear => integer().nullable()();
  IntColumn get endMonth => integer().nullable()();
  BoolColumn get isSavings => boolean().withDefault(const Constant(false))();

  /// Só relevante quando isSavings: aporte soma no pote das metas (default
  /// true). Migração marca recorrentes existentes como contando.
  BoolColumn get savingsCountsToGoal =>
      boolean().withDefault(const Constant(true))();
}

/// Override do valor de uma recorrente num ciclo (energia variou no mês).
class RecurringOverridesTable extends Table {
  IntColumn get templateId =>
      integer().references(RecurringTemplatesTable, #id)();
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();
  IntColumn get amountCents => integer()();

  @override
  Set<Column> get primaryKey => {templateId, cycleYear, cycleMonth};
}

/// Override da renda num ciclo (renda variável: mês que recebeu diferente; 13º entra
/// aqui também — decisão da Q5).
class IncomeOverridesTable extends Table {
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();
  IntColumn get amountCents => integer()();

  @override
  Set<Column> get primaryKey => {cycleYear, cycleMonth};
}

/// Cartões de crédito (fatia 1). Dias validados no domínio/form (1–31) e
/// reforçados com CHECK no banco.
class CreditCardsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  // Padrão do Drift pra CHECK: o getter referencia a si mesmo de propósito.
  IntColumn get closingDay =>
      // ignore: recursive_getters
      integer().check(closingDay.isBetweenValues(1, 31))();
  // ignore: recursive_getters
  IntColumn get dueDay => integer().check(dueDay.isBetweenValues(1, 31))();
}

/// Contas bancárias: só rótulo de origem (sem saldo).
class AccountsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
}

/// Categorias de lançamento (semeadas por padrão; editáveis).
class CategoriesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
}

/// Pessoas (atributo de cobrança). Invariante "exatamente uma isSelf"
/// garantida na camada de repositório (setSelfPerson/deletePerson).
class PersonsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  BoolColumn get isSelf => boolean().withDefault(const Constant(false))();
}

/// Lançamentos. Valor SEMPRE em centavos (int). `sourceType` 0=card 1=account
/// (índice do enum de domínio). `installmentCount` default 1 (à vista).
class TransactionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get amountCents => integer()();
  IntColumn get sourceType => integer()();
  IntColumn get sourceId => integer()();
  IntColumn get categoryId => integer().references(CategoriesTable, #id)();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get personId => integer().references(PersonsTable, #id)();
  DateTimeColumn get date => dateTime()();
  IntColumn get installmentCount =>
      integer().withDefault(const Constant(1))();
  BoolColumn get isSavings => boolean().withDefault(const Constant(false))();

  /// Só relevante quando isSavings: aporte soma no pote das metas (default
  /// true). Migração marca lançamentos existentes como contando.
  BoolColumn get savingsCountsToGoal =>
      boolean().withDefault(const Constant(true))();
}

/// Override manual do total de uma fatura (IOF/encargo). Um por cartão+ciclo.
class InvoiceOverridesTable extends Table {
  IntColumn get cardId => integer().references(CreditCardsTable, #id)();
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();
  IntColumn get totalCents => integer()();

  @override
  Set<Column> get primaryKey => {cardId, cycleYear, cycleMonth};
}

/// Vencidos soltos (sem ciclo): valores em atraso fora do fluxo de ciclos.
class OverdueItemsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get description => text().withLength(min: 1, max: 80)();
  IntColumn get amountCents => integer()();
  IntColumn get personId => integer().references(PersonsTable, #id)();
  DateTimeColumn get receivedAt => dateTime().nullable()();
}

/// Fatura paga: presença da linha = paga (cartão+ciclo).
class InvoicePaymentsTable extends Table {
  IntColumn get cardId => integer().references(CreditCardsTable, #id)();
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();

  @override
  Set<Column> get primaryKey => {cardId, cycleYear, cycleMonth};
}

/// "Pagou": presença da linha = pessoa quitou o ciclo (pessoa+ciclo).
class ReceivableSettlementsTable extends Table {
  IntColumn get personId => integer().references(PersonsTable, #id)();
  IntColumn get cycleYear => integer()();
  IntColumn get cycleMonth => integer()();

  @override
  Set<Column> get primaryKey => {personId, cycleYear, cycleMonth};
}

/// Banco Drift (SQLite type-safe). A camada `data` é a única que conhece o
/// Drift; domínio e UI falam só com a interface `Repository`.
/// (RN: equivale a trocar AsyncStorage/SQLite cru por um ORM tipado com
/// migrações versionadas.)
@DriftDatabase(tables: [
  SettingsTable,
  CreditCardsTable,
  AccountsTable,
  CategoriesTable,
  PersonsTable,
  TransactionsTable,
  InvoiceOverridesTable,
  RecurringTemplatesTable,
  RecurringOverridesTable,
  IncomeOverridesTable,
  InvoicePaymentsTable,
  ReceivableSettlementsTable,
  OverdueItemsTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedSettings();
          await _seedCategoriesAndPersons();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // v1 -> v2: colunas de settings renomeadas pra inglês (era
            // diaPagamento/diasAntecedenciaLembrete). Settings só tem
            // defaults em dev -> drop + recria + re-seed, sem perda real.
            await m.deleteTable(settingsTable.actualTableName);
            await m.createTable(settingsTable);
            await _seedSettings();
            await m.createTable(creditCardsTable);
          }
          if (from < 3) {
            // v2 -> v3: contas, categorias e pessoas (com seeds).
            await m.createTable(accountsTable);
            await m.createTable(categoriesTable);
            await m.createTable(personsTable);
            await _seedCategoriesAndPersons();
          }
          if (from < 4) {
            // v3 -> v4: lançamentos.
            await m.createTable(transactionsTable);
          }
          if (from < 5) {
            // v4 -> v5: overrides de fatura.
            await m.createTable(invoiceOverridesTable);
          }
          if (from < 6) {
            // v5 -> v6: renda default + recorrentes + overrides.
            await m.addColumn(settingsTable, settingsTable.defaultIncomeCents);
            await m.createTable(recurringTemplatesTable);
            await m.createTable(recurringOverridesTable);
            await m.createTable(incomeOverridesTable);
          }
          if (from < 7) {
            // v6 -> v7: poupança avulsa no lançamento.
            await m.addColumn(
                transactionsTable, transactionsTable.isSavings);
          }
          if (from < 8) {
            // v7 -> v8: status de pagamento (fatura paga / pessoa pagou).
            await m.createTable(invoicePaymentsTable);
            await m.createTable(receivableSettlementsTable);
          }
          if (from < 9) {
            // v8 -> v9: vencidos soltos.
            await m.createTable(overdueItemsTable);
          }
          if (from < 10) {
            // v9 -> v10: flag de onboarding.
            await m.addColumn(settingsTable, settingsTable.onboardingDone);
          }
          if (from < 11) {
            // v10 -> v11: metas de renda. Settings ganham percentuais,
            // múltiplos e saldo-base/âncora do pote; lançamentos e recorrentes
            // ganham savingsCountsToGoal (default true -> aportes existentes
            // passam a contar pra meta; o usuário ajusta no form depois).
            await m.addColumn(settingsTable, settingsTable.savingsTargetPct);
            await m.addColumn(settingsTable, settingsTable.fixedCapPct);
            await m.addColumn(settingsTable, settingsTable.dailyTargetPct);
            await m.addColumn(settingsTable, settingsTable.milestoneMultiple);
            await m.addColumn(settingsTable, settingsTable.goalMultiple);
            await m.addColumn(settingsTable, settingsTable.investedBaseCents);
            await m.addColumn(settingsTable, settingsTable.investedAnchorYear);
            await m.addColumn(settingsTable, settingsTable.investedAnchorMonth);
            await m.addColumn(
                transactionsTable, transactionsTable.savingsCountsToGoal);
            await m.addColumn(recurringTemplatesTable,
                recurringTemplatesTable.savingsCountsToGoal);
          }
        },
      );

  /// Seed da linha única de settings (id explícito; INTEGER PRIMARY KEY
  /// auto-atribuiria rowid se ausente).
  Future<void> _seedSettings() => into(settingsTable)
      .insert(SettingsTableCompanion.insert(id: const Value(0)));

  /// Seeds iniciais: categorias usuais + a pessoa principal (Eu). Outras
  /// pessoas são cadastradas pelo usuário no app.
  Future<void> _seedCategoriesAndPersons() async {
    const categories = [
      'Mercado',
      'Farmácia',
      'Gasolina',
      'Lanches',
      'Contas Fixas',
      'Assinaturas',
      'Outras Lojas',
      'Agropecuária',
      'Saúde',
      'Lazer',
      'Outros',
    ];
    for (final name in categories) {
      await into(categoriesTable)
          .insert(CategoriesTableCompanion.insert(name: name));
    }
    await into(personsTable).insert(
        PersonsTableCompanion.insert(name: 'Eu', isSelf: const Value(true)));
  }

  // Settings é singleton -> getSingle sem filtro (só existe uma linha).
  Future<SettingsTableData> getSettings() => select(settingsTable).getSingle();

  Stream<SettingsTableData> watchSettings() =>
      select(settingsTable).watchSingle();

  // ---- Cartões ----

  Stream<List<CreditCardsTableData>> watchCards() =>
      (select(creditCardsTable)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch();

  Future<int> upsertCard(CreditCardsTableCompanion entry) =>
      into(creditCardsTable).insertOnConflictUpdate(entry);

  Future<void> deleteCard(int id) =>
      (delete(creditCardsTable)..where((t) => t.id.equals(id))).go();

  // ---- Contas ----

  Stream<List<AccountsTableData>> watchAccounts() =>
      (select(accountsTable)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch();

  Future<int> upsertAccount(AccountsTableCompanion entry) =>
      into(accountsTable).insertOnConflictUpdate(entry);

  Future<void> deleteAccount(int id) =>
      (delete(accountsTable)..where((t) => t.id.equals(id))).go();

  // ---- Categorias ----

  Stream<List<CategoriesTableData>> watchCategories() =>
      (select(categoriesTable)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch();

  Future<int> upsertCategory(CategoriesTableCompanion entry) =>
      into(categoriesTable).insertOnConflictUpdate(entry);

  Future<void> deleteCategory(int id) =>
      (delete(categoriesTable)..where((t) => t.id.equals(id))).go();

  // ---- Pessoas ----

  Stream<List<PersonsTableData>> watchPersons() => (select(personsTable)
        ..orderBy([
          (t) => OrderingTerm.desc(t.isSelf), // Eu primeiro
          (t) => OrderingTerm.asc(t.name),
        ]))
      .watch();

  Future<int> upsertPerson(PersonsTableCompanion entry) =>
      into(personsTable).insertOnConflictUpdate(entry);

  Future<PersonsTableData> getPerson(int id) =>
      (select(personsTable)..where((t) => t.id.equals(id))).getSingle();

  Future<void> deletePerson(int id) =>
      (delete(personsTable)..where((t) => t.id.equals(id))).go();

  // ---- Lançamentos ----

  Stream<List<TransactionsTableData>> watchTransactions() =>
      (select(transactionsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .watch();

  Future<int> upsertTransaction(TransactionsTableCompanion entry) =>
      into(transactionsTable).insertOnConflictUpdate(entry);

  Future<void> deleteTransaction(int id) =>
      (delete(transactionsTable)..where((t) => t.id.equals(id))).go();

  // ---- Recorrentes ----

  Stream<List<RecurringTemplatesTableData>> watchRecurringTemplates() =>
      (select(recurringTemplatesTable)
            ..orderBy([(t) => OrderingTerm.asc(t.description)]))
          .watch();

  Future<int> upsertRecurringTemplate(RecurringTemplatesTableCompanion entry) =>
      into(recurringTemplatesTable).insertOnConflictUpdate(entry);

  Future<void> deleteRecurringTemplate(int id) => transaction(() async {
        await (delete(recurringOverridesTable)
              ..where((t) => t.templateId.equals(id)))
            .go();
        await (delete(recurringTemplatesTable)..where((t) => t.id.equals(id)))
            .go();
      });

  Stream<List<RecurringOverridesTableData>> watchRecurringOverrides(
          int year, int month) =>
      (select(recurringOverridesTable)
            ..where((t) =>
                t.cycleYear.equals(year) & t.cycleMonth.equals(month)))
          .watch();

  Future<void> setRecurringOverride(
          int templateId, int year, int month, int amountCents) =>
      into(recurringOverridesTable).insertOnConflictUpdate(
        RecurringOverridesTableCompanion.insert(
          templateId: templateId,
          cycleYear: year,
          cycleMonth: month,
          amountCents: amountCents,
        ),
      );

  Future<void> clearRecurringOverride(int templateId, int year, int month) =>
      (delete(recurringOverridesTable)
            ..where((t) =>
                t.templateId.equals(templateId) &
                t.cycleYear.equals(year) &
                t.cycleMonth.equals(month)))
          .go();

  // ---- Renda / settings ----

  Future<void> setDefaultIncome(int cents) =>
      (update(settingsTable)..where((t) => t.id.equals(0)))
          .write(SettingsTableCompanion(defaultIncomeCents: Value(cents)));

  /// Atualiza só os campos de meta passados (null = mantém). Âncora é par
  /// year/month; passar [clearAnchor] zera ambos.
  Future<void> updateGoalSettings({
    double? savingsTargetPct,
    double? fixedCapPct,
    double? dailyTargetPct,
    int? milestoneMultiple,
    int? goalMultiple,
    int? investedBaseCents,
    int? anchorYear,
    int? anchorMonth,
    bool clearAnchor = false,
  }) =>
      (update(settingsTable)..where((t) => t.id.equals(0)))
          .write(SettingsTableCompanion(
        savingsTargetPct: savingsTargetPct == null
            ? const Value.absent()
            : Value(savingsTargetPct),
        fixedCapPct:
            fixedCapPct == null ? const Value.absent() : Value(fixedCapPct),
        dailyTargetPct: dailyTargetPct == null
            ? const Value.absent()
            : Value(dailyTargetPct),
        milestoneMultiple: milestoneMultiple == null
            ? const Value.absent()
            : Value(milestoneMultiple),
        goalMultiple:
            goalMultiple == null ? const Value.absent() : Value(goalMultiple),
        investedBaseCents: investedBaseCents == null
            ? const Value.absent()
            : Value(investedBaseCents),
        investedAnchorYear: clearAnchor
            ? const Value(null)
            : (anchorYear == null ? const Value.absent() : Value(anchorYear)),
        investedAnchorMonth: clearAnchor
            ? const Value(null)
            : (anchorMonth == null
                ? const Value.absent()
                : Value(anchorMonth)),
      ));

  Future<void> updateSettings(
          {int? payday, int? reminderDaysBefore, bool? onboardingDone}) =>
      (update(settingsTable)..where((t) => t.id.equals(0)))
          .write(SettingsTableCompanion(
        payday: payday == null ? const Value.absent() : Value(payday),
        reminderDaysBefore: reminderDaysBefore == null
            ? const Value.absent()
            : Value(reminderDaysBefore),
        onboardingDone: onboardingDone == null
            ? const Value.absent()
            : Value(onboardingDone),
      ));

  Stream<IncomeOverridesTableData?> watchIncomeOverride(int year, int month) =>
      (select(incomeOverridesTable)
            ..where((t) =>
                t.cycleYear.equals(year) & t.cycleMonth.equals(month)))
          .watchSingleOrNull();

  Future<void> setIncomeOverride(int year, int month, int amountCents) =>
      into(incomeOverridesTable).insertOnConflictUpdate(
        IncomeOverridesTableCompanion.insert(
          cycleYear: year,
          cycleMonth: month,
          amountCents: amountCents,
        ),
      );

  Future<void> clearIncomeOverride(int year, int month) =>
      (delete(incomeOverridesTable)
            ..where((t) =>
                t.cycleYear.equals(year) & t.cycleMonth.equals(month)))
          .go();

  // ---- Vencidos ----

  Stream<List<OverdueItemsTableData>> watchOverdueItems() =>
      (select(overdueItemsTable)
            ..orderBy([
              (t) => OrderingTerm.asc(t.receivedAt), // abertos primeiro
              (t) => OrderingTerm.asc(t.description),
            ]))
          .watch();

  Future<int> upsertOverdueItem(OverdueItemsTableCompanion entry) =>
      into(overdueItemsTable).insertOnConflictUpdate(entry);

  Future<void> setOverdueReceived(int id, DateTime? receivedAt) =>
      (update(overdueItemsTable)..where((t) => t.id.equals(id)))
          .write(OverdueItemsTableCompanion(receivedAt: Value(receivedAt)));

  Future<void> deleteOverdueItem(int id) =>
      (delete(overdueItemsTable)..where((t) => t.id.equals(id))).go();

  // ---- Status de pagamento ----

  Stream<Set<int>> watchPaidCards(int year, int month) =>
      (select(invoicePaymentsTable)
            ..where((t) =>
                t.cycleYear.equals(year) & t.cycleMonth.equals(month)))
          .watch()
          .map((rows) => {for (final r in rows) r.cardId});

  Future<void> setInvoicePaid(
      int cardId, int year, int month, bool paid) async {
    if (paid) {
      await into(invoicePaymentsTable).insertOnConflictUpdate(
        InvoicePaymentsTableCompanion.insert(
            cardId: cardId, cycleYear: year, cycleMonth: month),
      );
    } else {
      await (delete(invoicePaymentsTable)
            ..where((t) =>
                t.cardId.equals(cardId) &
                t.cycleYear.equals(year) &
                t.cycleMonth.equals(month)))
          .go();
    }
  }

  Stream<Set<int>> watchSettledPersons(int year, int month) =>
      (select(receivableSettlementsTable)
            ..where((t) =>
                t.cycleYear.equals(year) & t.cycleMonth.equals(month)))
          .watch()
          .map((rows) => {for (final r in rows) r.personId});

  Future<void> setReceived(
      int personId, int year, int month, bool received) async {
    if (received) {
      await into(receivableSettlementsTable).insertOnConflictUpdate(
        ReceivableSettlementsTableCompanion.insert(
            personId: personId, cycleYear: year, cycleMonth: month),
      );
    } else {
      await (delete(receivableSettlementsTable)
            ..where((t) =>
                t.personId.equals(personId) &
                t.cycleYear.equals(year) &
                t.cycleMonth.equals(month)))
          .go();
    }
  }

  // ---- Overrides de fatura ----

  Stream<InvoiceOverridesTableData?> watchInvoiceOverride(
          int cardId, int year, int month) =>
      (select(invoiceOverridesTable)
            ..where((t) =>
                t.cardId.equals(cardId) &
                t.cycleYear.equals(year) &
                t.cycleMonth.equals(month)))
          .watchSingleOrNull();

  Future<void> setInvoiceOverride(
          int cardId, int year, int month, int totalCents) =>
      into(invoiceOverridesTable).insertOnConflictUpdate(
        InvoiceOverridesTableCompanion.insert(
          cardId: cardId,
          cycleYear: year,
          cycleMonth: month,
          totalCents: totalCents,
        ),
      );

  Future<void> clearInvoiceOverride(int cardId, int year, int month) =>
      (delete(invoiceOverridesTable)
            ..where((t) =>
                t.cardId.equals(cardId) &
                t.cycleYear.equals(year) &
                t.cycleMonth.equals(month)))
          .go();

  /// Transação: limpa isSelf de todos e seta no [id].
  Future<void> setSelfPerson(int id) => transaction(() async {
        await update(personsTable)
            .write(const PersonsTableCompanion(isSelf: Value(false)));
        await (update(personsTable)..where((t) => t.id.equals(id)))
            .write(const PersonsTableCompanion(isSelf: Value(true)));
      });

  static QueryExecutor _open() => driftDatabase(name: 'meu_bolso');
}
