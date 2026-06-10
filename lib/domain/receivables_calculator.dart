import '../core/cycle.dart';
import '../core/money.dart';
import 'invoice_calculator.dart';
import 'models/credit_card.dart';
import 'models/recurring_template.dart';
import 'models/transaction.dart';
import 'recurring_generator.dart';

/// Quanto cobrar de cada pessoa (≠ self) num ciclo — a dor original do app.
/// Soma, por pessoa: parcelas de cartão do ciclo + lançamentos em conta +
/// recorrentes (ex: financiamento do carro da Ana). Exclui a pessoa `isSelf`.
/// Ciclo sem terceiros -> mapa vazio. Lógica pura.
Map<int, Money> calculateReceivables({
  required YearMonth cycle,
  required List<Transaction> transactions,
  required List<CreditCard> cards,
  required List<RecurringTemplate> recurringTemplates,
  required Map<int, Money> recurringOverrides,
  required int payday,
  required int selfPersonId,
}) {
  final totals = <int, Money>{};

  void add(int personId, Money amount) {
    if (personId == selfPersonId) return;
    totals[personId] = (totals[personId] ?? const Money(0)) + amount;
  }

  // Parcelas de cartão que caem neste ciclo (derivadas das faturas) —
  // recorrentes de cartão (ex: assinatura da Ana) já vêm como entries.
  for (final card in cards) {
    final invoice = calculateInvoice(
      card: card,
      cycle: cycle,
      transactions: transactions,
      payday: payday,
      recurringTemplates: recurringTemplates,
      recurringOverrides: recurringOverrides,
    );
    for (final entry in invoice.entries) {
      add(entry.transaction.personId, entry.amount);
    }
  }

  // Lançamentos em conta cujo ciclo (pela data) é este.
  for (final tx in transactions) {
    if (tx.sourceType != SourceType.account) continue;
    if (cycleForDueDate(tx.date, payday: payday) != cycle) continue;
    add(tx.personId, tx.amount);
  }

  // Recorrentes de terceiros em CONTA (financiamento da Ana, boleto do
  // Bruno...). As de cartão já entraram pelas faturas acima.
  for (final instance in generateRecurring(
    cycle: cycle,
    templates: recurringTemplates,
    overrides: recurringOverrides,
    payday: payday,
  )) {
    if (instance.template.sourceType == SourceType.card) continue;
    add(instance.template.personId, instance.amount);
  }

  return totals;
}
