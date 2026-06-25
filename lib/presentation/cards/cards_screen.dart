import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../domain/models/credit_card.dart';
import '../invoices/invoice_detail_screen.dart';
import 'card_form_screen.dart';
import 'cards_list_view_model.dart';

/// Lista de cartões: tap edita, swipe deleta (com confirmação), FAB adiciona.
/// Itens em superfície sólida (glass é só pra heróis — regra do design system).
class CardsScreen extends ConsumerWidget {
  const CardsScreen({super.key});

  void _openForm(BuildContext context, [CreditCard? card]) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CardFormScreen(card: card)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final cards = ref.watch(cardsListViewModelProvider);

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Cartões'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: cards.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Erro: $e', style: TextStyle(color: t.negative)),
        ),
        data: (list) => list.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.creditCard,
                        size: 48, color: t.textSecondary),
                    const SizedBox(height: AppSpacing.md),
                    Text('Nenhum cartão ainda',
                        style: TextStyle(color: t.textSecondary)),
                    Text('Toque em + para adicionar',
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
                  final card = list[i];
                  return _CardTile(
                    card: card,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => InvoiceDetailScreen(card: card))),
                    onEdit: () => _openForm(context, card),
                    onDelete: () => _confirmDelete(context, ref, card),
                  )
                      .animate()
                      .fadeIn(duration: 300.ms, delay: (50 * i).ms)
                      .slideY(begin: 0.1, curve: Curves.easeOut);
                },
              ),
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref, CreditCard card) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Excluir ${card.name}?'),
        content: const Text(
            'Lançamentos associados a este cartão não serão apagados.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      // Comando no ViewModel — a View não conhece mais o Repository.
      await ref.read(cardsListViewModelProvider.notifier).delete(card.id);
    }
  }
}

class _CardTile extends StatelessWidget {
  final CreditCard card;
  final VoidCallback onTap; // abre a fatura
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CardTile({
    required this.card,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Dismissible(
      key: ValueKey(card.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onDelete();
        return false; // a exclusão real passa pelo diálogo de confirmação
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: t.negative.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
        child: Icon(LucideIcons.trash2, color: t.negative),
      ),
      child: Material(
        color: t.surfaceAlt,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(LucideIcons.creditCard, color: t.accent),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(card.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 16)),
                      Text(
                        'Fecha dia ${card.closingDay} · vence dia ${card.dueDay}',
                        style:
                            TextStyle(color: t.textSecondary, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.pencil,
                      size: 18, color: t.textSecondary),
                  onPressed: onEdit,
                ),
                Icon(LucideIcons.chevronRight, color: t.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
