import 'package:manager/core/cycle.dart';
import 'package:manager/core/money.dart';
import 'package:manager/domain/models/account.dart';
import 'package:manager/domain/models/category.dart';
import 'package:manager/domain/models/credit_card.dart';
import 'package:manager/domain/models/overdue_item.dart';
import 'package:manager/domain/models/person.dart';
import 'package:manager/domain/models/recurring_template.dart';
import 'package:manager/domain/models/transaction.dart';
import 'package:manager/domain/repository.dart';

/// Fake síncrono pra widget tests: streams de valor fixo, sem Drift (sem
/// timers pendentes no teardown). Ajuste os campos pra montar cenários.
class FakeRepository implements Repository {
  AppSettings settings;
  List<CreditCard> cards;
  List<Account> accounts;
  List<Category> categories;
  List<Person> persons;
  List<Transaction> transactions;
  List<RecurringTemplate> recurringTemplates;
  Money income;

  FakeRepository({
    this.settings = const AppSettings(
        payday: 16, reminderDaysBefore: 3, onboardingDone: true),
    this.cards = const [],
    this.accounts = const [],
    this.categories = const [Category(id: 1, name: 'Mercado')],
    this.persons = const [Person(id: 1, name: 'Eu', isSelf: true)],
    this.transactions = const [],
    this.recurringTemplates = const [],
    this.income = const Money(0),
  });

  @override
  Future<AppSettings> getSettings() async => settings;
  @override
  Stream<AppSettings> watchSettings() => Stream.value(settings);
  @override
  Future<void> updateSettings(
      {int? payday, int? reminderDaysBefore, bool? onboardingDone}) async {}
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
  }) async {}

  @override
  Stream<List<CreditCard>> watchCards() => Stream.value(cards);
  @override
  Future<int> upsertCard(
          {int? id,
          required String name,
          required int closingDay,
          required int dueDay}) async =>
      id ?? 1;
  @override
  Future<void> deleteCard(int id) async {}

  @override
  Stream<List<Account>> watchAccounts() => Stream.value(accounts);
  @override
  Future<int> upsertAccount({int? id, required String name}) async => id ?? 1;
  @override
  Future<void> deleteAccount(int id) async {}

  @override
  Stream<List<Category>> watchCategories() => Stream.value(categories);
  @override
  Future<int> upsertCategory({int? id, required String name}) async => id ?? 1;
  @override
  Future<void> deleteCategory(int id) async {}

  @override
  Stream<List<Person>> watchPersons() => Stream.value(persons);
  @override
  Future<int> upsertPerson({int? id, required String name}) async => id ?? 1;
  @override
  Future<void> deletePerson(int id) async {}
  @override
  Future<void> setSelfPerson(int id) async {}

  @override
  Stream<List<Transaction>> watchTransactions() => Stream.value(transactions);
  @override
  Future<int> upsertTransaction(
          {int? id,
          required Money amount,
          required SourceType sourceType,
          required int sourceId,
          required int categoryId,
          required String description,
          required int personId,
          required DateTime date,
          int installmentCount = 1,
          bool isSavings = false,
          bool savingsCountsToGoal = true}) async =>
      id ?? 1;
  @override
  Future<void> deleteTransaction(int id) async {}

  @override
  Stream<Money?> watchInvoiceOverride(int cardId, YearMonth cycle) =>
      Stream.value(null);
  @override
  Future<void> setInvoiceOverride(
      int cardId, YearMonth cycle, Money total) async {}
  @override
  Future<void> clearInvoiceOverride(int cardId, YearMonth cycle) async {}

  @override
  Stream<List<RecurringTemplate>> watchRecurringTemplates() =>
      Stream.value(recurringTemplates);
  @override
  Future<int> upsertRecurringTemplate(
          {int? id,
          required String description,
          required int categoryId,
          required SourceType sourceType,
          required int sourceId,
          required Money defaultAmount,
          required int dueDay,
          required int personId,
          required YearMonth startCycle,
          YearMonth? endCycle,
          bool isSavings = false,
          bool savingsCountsToGoal = true}) async =>
      id ?? 1;
  @override
  Future<void> deleteRecurringTemplate(int id) async {}
  @override
  Stream<Map<int, Money>> watchRecurringOverrides(YearMonth cycle) =>
      Stream.value(const {});
  @override
  Future<void> setRecurringOverride(
      int templateId, YearMonth cycle, Money amount) async {}
  @override
  Future<void> clearRecurringOverride(int templateId, YearMonth cycle) async {}

  @override
  Stream<List<OverdueItem>> watchOverdueItems() => Stream.value(const []);
  @override
  Future<int> upsertOverdueItem(
          {int? id,
          required String description,
          required Money amount,
          required int personId}) async =>
      id ?? 1;
  @override
  Future<void> setOverdueReceived(int id, DateTime? receivedAt) async {}
  @override
  Future<void> deleteOverdueItem(int id) async {}

  @override
  Stream<Set<int>> watchPaidCards(YearMonth cycle) => Stream.value(const {});
  @override
  Future<void> setInvoicePaid(int cardId, YearMonth cycle, bool paid) async {}
  @override
  Stream<Set<int>> watchSettledPersons(YearMonth cycle) =>
      Stream.value(const {});
  @override
  Future<void> setReceived(
      int personId, YearMonth cycle, bool received) async {}

  @override
  Future<void> setDefaultIncome(Money amount) async {}
  @override
  Stream<Money> watchIncome(YearMonth cycle) => Stream.value(income);
  @override
  Future<void> setIncomeOverride(YearMonth cycle, Money amount) async {}
  @override
  Future<void> clearIncomeOverride(YearMonth cycle) async {}
}
