import '../core/cycle.dart';
import '../core/money.dart';
import 'models/account.dart';
import 'models/category.dart';
import 'models/credit_card.dart';
import 'models/overdue_item.dart';
import 'models/person.dart';
import 'models/recurring_template.dart';
import 'models/transaction.dart';

/// Configuração global do app (modelo de domínio, sem Drift).
class AppSettings {
  final int payday; // âncora do ciclo (default 16)
  final int reminderDaysBefore;
  final Money defaultIncome; // renda mensal default
  final bool onboardingDone;

  // ---- Metas de renda ----
  final double savingsTargetPct; // meta poupança mensal (0.20)
  final double fixedCapPct; // teto gastos fixos (0.50)
  final double dailyTargetPct; // meta dia-a-dia (0.30)
  final int milestoneMultiple; // marco do pote (6×)
  final int goalMultiple; // objetivo do pote (93×)
  final Money investedBase; // saldo já guardado na âncora
  final YearMonth? investedAnchor; // ciclo a partir do qual aportes somam

  const AppSettings({
    required this.payday,
    required this.reminderDaysBefore,
    this.defaultIncome = const Money(0),
    this.onboardingDone = false,
    this.savingsTargetPct = 0.20,
    this.fixedCapPct = 0.50,
    this.dailyTargetPct = 0.30,
    this.milestoneMultiple = 6,
    this.goalMultiple = 93,
    this.investedBase = const Money(0),
    this.investedAnchor,
  });
}

/// Contrato de persistência. O domínio e a UI dependem SÓ desta interface —
/// nunca do Drift. Isso permite trocar a implementação por Firebase no futuro
/// sem tocar em domínio/UI (decisão do PRD).
///
/// (RN: pense nisto como a fronteira entre seus hooks/serviços e o backend —
/// a UI não sabe se é SQLite local ou nuvem.)
abstract interface class Repository {
  Future<AppSettings> getSettings();
  Stream<AppSettings> watchSettings();

  /// Atualiza só os campos passados (null = mantém).
  Future<void> updateSettings(
      {int? payday, int? reminderDaysBefore, bool? onboardingDone});

  /// Atualiza só os campos de meta passados (null = mantém). `anchor` define o
  /// ciclo-âncora do pote; `clearAnchor` zera a âncora.
  Future<void> updateGoalSettings({
    double? savingsTargetPct,
    double? fixedCapPct,
    double? dailyTargetPct,
    int? milestoneMultiple,
    int? goalMultiple,
    Money? investedBase,
    YearMonth? anchor,
    bool clearAnchor,
  });

  // Cartões (fatia 1)
  Stream<List<CreditCard>> watchCards();

  /// `id == null` -> insere; senão atualiza. Retorna o id persistido.
  Future<int> upsertCard({
    int? id,
    required String name,
    required int closingDay,
    required int dueDay,
  });

  Future<void> deleteCard(int id);

  // Contas (fatia 2)
  Stream<List<Account>> watchAccounts();
  Future<int> upsertAccount({int? id, required String name});
  Future<void> deleteAccount(int id);

  // Categorias (fatia 2)
  Stream<List<Category>> watchCategories();
  Future<int> upsertCategory({int? id, required String name});
  Future<void> deleteCategory(int id);

  // Pessoas (fatia 2)
  Stream<List<Person>> watchPersons();
  Future<int> upsertPerson({int? id, required String name});

  /// Lança [StateError] se a pessoa for a `isSelf` — primeiro eleja outra
  /// com [setSelfPerson] (invariante: exatamente uma isSelf).
  Future<void> deletePerson(int id);

  /// Transfere a flag `isSelf` para [id] (transação: limpa as demais).
  Future<void> setSelfPerson(int id);

  // Lançamentos (fatia 3 — à vista; parcelamento na fatia 4)
  Stream<List<Transaction>> watchTransactions();

  Future<int> upsertTransaction({
    int? id,
    required Money amount,
    required SourceType sourceType,
    required int sourceId,
    required int categoryId,
    required String description,
    required int personId,
    required DateTime date,
    int installmentCount = 1,
    bool isSavings = false,
    bool savingsCountsToGoal = true,
  });

  Future<void> deleteTransaction(int id);

  // Override de fatura (fatia 5) — modo híbrido do InvoiceCalculator
  Stream<Money?> watchInvoiceOverride(int cardId, YearMonth cycle);
  Future<void> setInvoiceOverride(int cardId, YearMonth cycle, Money total);
  Future<void> clearInvoiceOverride(int cardId, YearMonth cycle);

  // Recorrentes (fatia 6)
  Stream<List<RecurringTemplate>> watchRecurringTemplates();

  Future<int> upsertRecurringTemplate({
    int? id,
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
    bool savingsCountsToGoal = true,
  });

  /// Apaga o template e seus overrides.
  Future<void> deleteRecurringTemplate(int id);

  /// Overrides de valor do ciclo: templateId -> valor.
  Stream<Map<int, Money>> watchRecurringOverrides(YearMonth cycle);
  Future<void> setRecurringOverride(
      int templateId, YearMonth cycle, Money amount);
  Future<void> clearRecurringOverride(int templateId, YearMonth cycle);

  // Vencidos (fatia 12) — documental, não toca o orçamento
  Stream<List<OverdueItem>> watchOverdueItems();
  Future<int> upsertOverdueItem({
    int? id,
    required String description,
    required Money amount,
    required int personId,
  });

  /// `receivedAt = null` reabre o item.
  Future<void> setOverdueReceived(int id, DateTime? receivedAt);
  Future<void> deleteOverdueItem(int id);

  // Status de pagamento (fatia 8)
  /// Cartões com fatura marcada como paga no ciclo.
  Stream<Set<int>> watchPaidCards(YearMonth cycle);
  Future<void> setInvoicePaid(int cardId, YearMonth cycle, bool paid);

  /// Pessoas que já quitaram o que deviam no ciclo.
  Stream<Set<int>> watchSettledPersons(YearMonth cycle);
  Future<void> setReceived(int personId, YearMonth cycle, bool received);

  // Renda (fatia 6): default em Settings + override por ciclo
  Future<void> setDefaultIncome(Money amount);

  /// Renda efetiva do ciclo (override ?? default). Reativa aos dois.
  Stream<Money> watchIncome(YearMonth cycle);
  Future<void> setIncomeOverride(YearMonth cycle, Money amount);
  Future<void> clearIncomeOverride(YearMonth cycle);
}
