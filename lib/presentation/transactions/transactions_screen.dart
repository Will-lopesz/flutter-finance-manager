import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../domain/models/transaction.dart' as domain;
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../registry/registry_providers.dart';
import 'transaction_form_screen.dart';

final transactionsProvider = StreamProvider<List<domain.Transaction>>(
  (ref) => ref.watch(repositoryProvider).watchTransactions(),
);

/// Lista simples de lançamentos (fatia 3) — vira detalhe de fatura na 5 e
/// dashboard na 7. Tap edita, swipe deleta.
class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final txs = ref.watch(transactionsProvider);
    final cards = ref.watch(cardsProvider).value ?? [];
    final accounts = ref.watch(accountsProvider).value ?? [];
    final categories = ref.watch(categoriesProvider).value ?? [];
    final persons = ref.watch(personsProvider).value ?? [];

    String sourceName(domain.Transaction tx) {
      switch (tx.sourceType) {
        case domain.SourceType.card:
          return cards.where((c) => c.id == tx.sourceId).firstOrNull?.name ??
              'Cartão removido';
        case domain.SourceType.account:
          return accounts.where((a) => a.id == tx.sourceId).firstOrNull?.name ??
              'Conta removida';
        case domain.SourceType.reserve:
          return tx.savingsCountsToGoal
              ? 'Saque da reserva (meta)'
              : 'Saque de reserva externa';
      }
    }

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Lançamentos'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const TransactionFormScreen())),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: txs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
            child: Text('Erro: $e', style: TextStyle(color: t.negative))),
        data: (list) => list.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.receipt,
                        size: 48, color: t.textSecondary),
                    const SizedBox(height: AppSpacing.md),
                    Text('Nenhum lançamento — toque em +',
                        style: TextStyle(color: t.textSecondary)),
                  ],
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: list.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final tx = list[i];
                  final person =
                      persons.where((p) => p.id == tx.personId).firstOrNull;
                  final category = categories
                      .where((c) => c.id == tx.categoryId)
                      .firstOrNull;
                  final title = tx.description.isNotEmpty
                      ? tx.description
                      : (category?.name ?? 'Lançamento');

                  return Dismissible(
                    key: ValueKey(tx.id),
                    direction: DismissDirection.endToStart,
                    confirmDismiss: (_) async {
                      await ref
                          .read(repositoryProvider)
                          .deleteTransaction(tx.id);
                      return false; // stream remove da lista
                    },
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: t.negative.withValues(alpha: 0.2),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusCard),
                      ),
                      child: Icon(LucideIcons.trash2, color: t.negative),
                    ),
                    child: Material(
                      color: t.surfaceAlt,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusCard),
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                TransactionFormScreen(transaction: tx),
                          ),
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusCard),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Row(
                            children: [
                              Icon(
                                switch (tx.sourceType) {
                                  domain.SourceType.card =>
                                    LucideIcons.creditCard,
                                  domain.SourceType.account =>
                                    LucideIcons.landmark,
                                  domain.SourceType.reserve =>
                                    LucideIcons.shield,
                                },
                                color: t.accent,
                                size: 20,
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(title,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w600)),
                                    Text(
                                      '${sourceName(tx)} · '
                                      '${tx.date.day.toString().padLeft(2, '0')}/${tx.date.month.toString().padLeft(2, '0')}'
                                      '${tx.installmentCount > 1 ? ' · ${tx.installmentCount}x' : ''}',
                                      style: TextStyle(
                                          color: t.textSecondary,
                                          fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(formatBrl(tx.amount),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600)),
                                  if (person != null && !person.isSelf)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.sm,
                                          vertical: 1),
                                      decoration: BoxDecoration(
                                        color: t.glow,
                                        borderRadius: BorderRadius.circular(
                                            AppSpacing.radiusPill),
                                      ),
                                      child: Text(person.name,
                                          style: TextStyle(
                                              color: t.accent,
                                              fontSize: 11)),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 250.ms, delay: (30 * i).ms)
                      .slideY(begin: 0.06, curve: Curves.easeOut);
                },
              ),
      ),
    );
  }
}
