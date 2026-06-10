import 'package:drift/drift.dart';

import '../core/cycle.dart';
import '../core/money.dart';
import '../domain/models/account.dart';
import '../domain/models/category.dart';
import '../domain/models/credit_card.dart';
import 'package:rxdart/rxdart.dart';

import '../domain/models/overdue_item.dart';
import '../domain/models/person.dart';
import '../domain/models/recurring_template.dart';
import '../domain/models/transaction.dart' as domain;
import '../domain/repository.dart';
import 'database.dart';

/// Implementação Drift da `Repository`. Mapeia linhas do Drift -> modelos de
/// domínio. Trocar por `FirebaseRepository` no futuro não afeta domínio/UI.
class DriftRepository implements Repository {
  final AppDatabase _db;
  DriftRepository(this._db);

  // ---- Settings ----

  AppSettings _mapSettings(SettingsTableData row) => AppSettings(
        payday: row.payday,
        reminderDaysBefore: row.reminderDaysBefore,
        defaultIncome: Money(row.defaultIncomeCents),
        onboardingDone: row.onboardingDone,
        savingsTargetPct: row.savingsTargetPct,
        fixedCapPct: row.fixedCapPct,
        dailyTargetPct: row.dailyTargetPct,
        milestoneMultiple: row.milestoneMultiple,
        goalMultiple: row.goalMultiple,
        investedBase: Money(row.investedBaseCents),
        investedAnchor:
            row.investedAnchorYear == null || row.investedAnchorMonth == null
                ? null
                : YearMonth(row.investedAnchorYear!, row.investedAnchorMonth!),
      );

  @override
  Future<AppSettings> getSettings() => _db.getSettings().then(_mapSettings);

  @override
  Stream<AppSettings> watchSettings() =>
      _db.watchSettings().map(_mapSettings);

  @override
  Future<void> updateSettings(
          {int? payday, int? reminderDaysBefore, bool? onboardingDone}) =>
      _db.updateSettings(
          payday: payday,
          reminderDaysBefore: reminderDaysBefore,
          onboardingDone: onboardingDone);

  @override
  Future<void> updateGoalSettings({
    double? savingsTargetPct,
    double? fixedCapPct,
    double? dailyTargetPct,
    int? milestoneMultiple,
    int? goalMultiple,
    Money? investedBase,
    YearMonth? anchor,
    bool clearAnchor = false,
  }) =>
      _db.updateGoalSettings(
        savingsTargetPct: savingsTargetPct,
        fixedCapPct: fixedCapPct,
        dailyTargetPct: dailyTargetPct,
        milestoneMultiple: milestoneMultiple,
        goalMultiple: goalMultiple,
        investedBaseCents: investedBase?.cents,
        anchorYear: anchor?.year,
        anchorMonth: anchor?.month,
        clearAnchor: clearAnchor,
      );

  // ---- Cartões ----

  CreditCard _mapCard(CreditCardsTableData row) => CreditCard(
        id: row.id,
        name: row.name,
        closingDay: row.closingDay,
        dueDay: row.dueDay,
      );

  @override
  Stream<List<CreditCard>> watchCards() =>
      _db.watchCards().map((rows) => rows.map(_mapCard).toList());

  @override
  Future<int> upsertCard({
    int? id,
    required String name,
    required int closingDay,
    required int dueDay,
  }) {
    assert(CreditCard.isValidDay(closingDay) && CreditCard.isValidDay(dueDay));
    return _db.upsertCard(CreditCardsTableCompanion(
      id: id == null ? const Value.absent() : Value(id),
      name: Value(name),
      closingDay: Value(closingDay),
      dueDay: Value(dueDay),
    ));
  }

  @override
  Future<void> deleteCard(int id) => _db.deleteCard(id);

  // ---- Contas ----

  @override
  Stream<List<Account>> watchAccounts() => _db.watchAccounts().map((rows) =>
      rows.map((r) => Account(id: r.id, name: r.name)).toList());

  @override
  Future<int> upsertAccount({int? id, required String name}) =>
      _db.upsertAccount(AccountsTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        name: Value(name),
      ));

  @override
  Future<void> deleteAccount(int id) => _db.deleteAccount(id);

  // ---- Categorias ----

  @override
  Stream<List<Category>> watchCategories() => _db.watchCategories().map(
      (rows) => rows.map((r) => Category(id: r.id, name: r.name)).toList());

  @override
  Future<int> upsertCategory({int? id, required String name}) =>
      _db.upsertCategory(CategoriesTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        name: Value(name),
      ));

  @override
  Future<void> deleteCategory(int id) => _db.deleteCategory(id);

  // ---- Pessoas ----

  @override
  Stream<List<Person>> watchPersons() => _db.watchPersons().map((rows) => rows
      .map((r) => Person(id: r.id, name: r.name, isSelf: r.isSelf))
      .toList());

  @override
  Future<int> upsertPerson({int? id, required String name}) =>
      _db.upsertPerson(PersonsTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        name: Value(name),
        // isSelf nunca via upsert — só via setSelfPerson (preserva invariante)
        isSelf: const Value.absent(),
      ));

  @override
  Future<void> deletePerson(int id) async {
    final person = await _db.getPerson(id);
    if (person.isSelf) {
      throw StateError(
          'Não dá pra excluir a pessoa "isSelf" — eleja outra antes.');
    }
    await _db.deletePerson(id);
  }

  @override
  Future<void> setSelfPerson(int id) => _db.setSelfPerson(id);

  // ---- Lançamentos ----

  domain.Transaction _mapTransaction(TransactionsTableData r) =>
      domain.Transaction(
        id: r.id,
        amount: Money(r.amountCents),
        sourceType: domain.SourceType.values[r.sourceType],
        sourceId: r.sourceId,
        categoryId: r.categoryId,
        description: r.description,
        personId: r.personId,
        date: r.date,
        installmentCount: r.installmentCount,
        isSavings: r.isSavings,
        savingsCountsToGoal: r.savingsCountsToGoal,
      );

  @override
  Stream<List<domain.Transaction>> watchTransactions() => _db
      .watchTransactions()
      .map((rows) => rows.map(_mapTransaction).toList());

  @override
  Future<int> upsertTransaction({
    int? id,
    required Money amount,
    required domain.SourceType sourceType,
    required int sourceId,
    required int categoryId,
    required String description,
    required int personId,
    required DateTime date,
    int installmentCount = 1,
    bool isSavings = false,
    bool savingsCountsToGoal = true,
  }) =>
      _db.upsertTransaction(TransactionsTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        amountCents: Value(amount.cents),
        sourceType: Value(sourceType.index),
        sourceId: Value(sourceId),
        categoryId: Value(categoryId),
        description: Value(description),
        personId: Value(personId),
        date: Value(date),
        installmentCount: Value(installmentCount),
        isSavings: Value(isSavings),
        savingsCountsToGoal: Value(savingsCountsToGoal),
      ));

  @override
  Future<void> deleteTransaction(int id) => _db.deleteTransaction(id);

  // ---- Overrides de fatura ----

  @override
  Stream<Money?> watchInvoiceOverride(int cardId, YearMonth cycle) => _db
      .watchInvoiceOverride(cardId, cycle.year, cycle.month)
      .map((row) => row == null ? null : Money(row.totalCents));

  @override
  Future<void> setInvoiceOverride(int cardId, YearMonth cycle, Money total) =>
      _db.setInvoiceOverride(cardId, cycle.year, cycle.month, total.cents);

  @override
  Future<void> clearInvoiceOverride(int cardId, YearMonth cycle) =>
      _db.clearInvoiceOverride(cardId, cycle.year, cycle.month);

  // ---- Recorrentes ----

  RecurringTemplate _mapTemplate(RecurringTemplatesTableData r) =>
      RecurringTemplate(
        id: r.id,
        description: r.description,
        categoryId: r.categoryId,
        sourceType: domain.SourceType.values[r.sourceType],
        sourceId: r.sourceId,
        defaultAmount: Money(r.defaultAmountCents),
        dueDay: r.dueDay,
        personId: r.personId,
        startCycle: YearMonth(r.startYear, r.startMonth),
        endCycle: r.endYear == null || r.endMonth == null
            ? null
            : YearMonth(r.endYear!, r.endMonth!),
        isSavings: r.isSavings,
        savingsCountsToGoal: r.savingsCountsToGoal,
      );

  @override
  Stream<List<RecurringTemplate>> watchRecurringTemplates() => _db
      .watchRecurringTemplates()
      .map((rows) => rows.map(_mapTemplate).toList());

  @override
  Future<int> upsertRecurringTemplate({
    int? id,
    required String description,
    required int categoryId,
    required domain.SourceType sourceType,
    required int sourceId,
    required Money defaultAmount,
    required int dueDay,
    required int personId,
    required YearMonth startCycle,
    YearMonth? endCycle,
    bool isSavings = false,
    bool savingsCountsToGoal = true,
  }) =>
      _db.upsertRecurringTemplate(RecurringTemplatesTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        description: Value(description),
        categoryId: Value(categoryId),
        sourceType: Value(sourceType.index),
        sourceId: Value(sourceId),
        defaultAmountCents: Value(defaultAmount.cents),
        dueDay: Value(dueDay),
        personId: Value(personId),
        startYear: Value(startCycle.year),
        startMonth: Value(startCycle.month),
        endYear: Value(endCycle?.year),
        endMonth: Value(endCycle?.month),
        isSavings: Value(isSavings),
        savingsCountsToGoal: Value(savingsCountsToGoal),
      ));

  @override
  Future<void> deleteRecurringTemplate(int id) =>
      _db.deleteRecurringTemplate(id);

  @override
  Stream<Map<int, Money>> watchRecurringOverrides(YearMonth cycle) =>
      _db.watchRecurringOverrides(cycle.year, cycle.month).map((rows) =>
          {for (final r in rows) r.templateId: Money(r.amountCents)});

  @override
  Future<void> setRecurringOverride(
          int templateId, YearMonth cycle, Money amount) =>
      _db.setRecurringOverride(
          templateId, cycle.year, cycle.month, amount.cents);

  @override
  Future<void> clearRecurringOverride(int templateId, YearMonth cycle) =>
      _db.clearRecurringOverride(templateId, cycle.year, cycle.month);

  // ---- Vencidos ----

  @override
  Stream<List<OverdueItem>> watchOverdueItems() =>
      _db.watchOverdueItems().map((rows) => [
            for (final r in rows)
              OverdueItem(
                id: r.id,
                description: r.description,
                amount: Money(r.amountCents),
                personId: r.personId,
                receivedAt: r.receivedAt,
              ),
          ]);

  @override
  Future<int> upsertOverdueItem({
    int? id,
    required String description,
    required Money amount,
    required int personId,
  }) =>
      _db.upsertOverdueItem(OverdueItemsTableCompanion(
        id: id == null ? const Value.absent() : Value(id),
        description: Value(description),
        amountCents: Value(amount.cents),
        personId: Value(personId),
      ));

  @override
  Future<void> setOverdueReceived(int id, DateTime? receivedAt) =>
      _db.setOverdueReceived(id, receivedAt);

  @override
  Future<void> deleteOverdueItem(int id) => _db.deleteOverdueItem(id);

  // ---- Status de pagamento ----

  @override
  Stream<Set<int>> watchPaidCards(YearMonth cycle) =>
      _db.watchPaidCards(cycle.year, cycle.month);

  @override
  Future<void> setInvoicePaid(int cardId, YearMonth cycle, bool paid) =>
      _db.setInvoicePaid(cardId, cycle.year, cycle.month, paid);

  @override
  Stream<Set<int>> watchSettledPersons(YearMonth cycle) =>
      _db.watchSettledPersons(cycle.year, cycle.month);

  @override
  Future<void> setReceived(int personId, YearMonth cycle, bool received) =>
      _db.setReceived(personId, cycle.year, cycle.month, received);

  // ---- Renda ----

  @override
  Future<void> setDefaultIncome(Money amount) =>
      _db.setDefaultIncome(amount.cents);

  @override
  Stream<Money> watchIncome(YearMonth cycle) => Rx.combineLatest2(
        _db.watchSettings(),
        _db.watchIncomeOverride(cycle.year, cycle.month),
        (settings, override) => override == null
            ? Money(settings.defaultIncomeCents)
            : Money(override.amountCents),
      );

  @override
  Future<void> setIncomeOverride(YearMonth cycle, Money amount) =>
      _db.setIncomeOverride(cycle.year, cycle.month, amount.cents);

  @override
  Future<void> clearIncomeOverride(YearMonth cycle) =>
      _db.clearIncomeOverride(cycle.year, cycle.month);
}
