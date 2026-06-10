import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_text.dart';
import '../../domain/models/overdue_item.dart';
import '../providers.dart';
import '../registry/registry_providers.dart';

final overdueItemsProvider = StreamProvider<List<OverdueItem>>(
  (ref) => ref.watch(repositoryProvider).watchOverdueItems(),
);

/// Vencidos soltos (sem ciclo): ledger documental do que te devem de antes.
/// Total em aberto por pessoa; marcar recebido NÃO mexe no orçamento.
class OverdueScreen extends ConsumerWidget {
  const OverdueScreen({super.key});

  Future<void> _openForm(BuildContext context, WidgetRef ref,
      {OverdueItem? item}) async {
    final persons = ref.read(personsProvider).value ?? [];
    final descriptionController =
        TextEditingController(text: item?.description ?? '');
    final amountController = TextEditingController(
        text: item == null ? '' : formatAmount(item.amount));
    var personId = item?.personId ??
        persons.where((p) => !p.isSelf).firstOrNull?.id ??
        persons.firstOrNull?.id;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(item == null ? 'Novo vencido' : 'Editar vencido'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descriptionController,
                autofocus: item == null,
                textCapitalization: TextCapitalization.sentences,
                decoration:
                    const InputDecoration(hintText: 'ex: Inversor, Boleto'),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                inputFormatters: [BrlInputFormatter()],
                decoration: const InputDecoration(prefixText: 'R\$ '),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final p in persons)
                    ChoiceChip(
                      label: Text(p.name),
                      selected: personId == p.id,
                      onSelected: (_) => setState(() => personId = p.id),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancelar')),
            TextButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Salvar')),
          ],
        ),
      ),
    );

    final amount = tryParseBrl(amountController.text);
    final description = descriptionController.text.trim();
    if (saved == true &&
        amount != null &&
        !amount.isZero &&
        description.isNotEmpty &&
        personId != null) {
      await ref.read(repositoryProvider).upsertOverdueItem(
            id: item?.id,
            description: description,
            amount: amount,
            personId: personId!,
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final items = ref.watch(overdueItemsProvider).value ?? [];
    final persons = ref.watch(personsProvider).value ?? [];

    final open = items.where((i) => i.isOpen).toList();
    final received = items.where((i) => !i.isOpen).toList();
    final totalOpen = sumMoney(open.map((i) => i.amount));

    // total em aberto por pessoa
    final byPerson = <int, Money>{};
    for (final item in open) {
      byPerson[item.personId] =
          (byPerson[item.personId] ?? const Money(0)) + item.amount;
    }

    String personName(int id) =>
        persons.where((p) => p.id == id).firstOrNull?.name ?? '?';

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Vencidos'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context, ref),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          GlassCard(
            child: Column(
              children: [
                Text('Em aberto',
                    style: TextStyle(color: t.textSecondary, fontSize: 13)),
                const SizedBox(height: AppSpacing.sm),
                GradientText(
                  formatBrl(totalOpen),
                  style: const TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w700),
                ),
                if (byPerson.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.md,
                    children: [
                      for (final e in byPerson.entries)
                        Text('${personName(e.key)}: ${formatBrl(e.value)}',
                            style: TextStyle(
                                color: t.textSecondary, fontSize: 13)),
                    ],
                  ),
                ],
              ],
            ),
          ).animate().fadeIn(duration: 350.ms),
          const SizedBox(height: AppSpacing.lg),
          if (items.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xl),
                child: Text('Nada vencido — bom sinal 🎉',
                    style: TextStyle(color: t.textSecondary)),
              ),
            ),
          for (final item in [...open, ...received])
            _OverdueTile(
              item: item,
              personName: personName(item.personId),
              onTap: () => _openForm(context, ref, item: item),
              onToggle: () => ref.read(repositoryProvider).setOverdueReceived(
                  item.id, item.isOpen ? DateTime.now() : null),
              onDelete: () =>
                  ref.read(repositoryProvider).deleteOverdueItem(item.id),
            ),
        ],
      ),
    );
  }
}

class _OverdueTile extends StatelessWidget {
  final OverdueItem item;
  final String personName;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _OverdueTile({
    required this.item,
    required this.personName,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Dismissible(
      key: ValueKey('overdue_${item.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onDelete();
        return false;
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
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Material(
          color: t.surfaceAlt,
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, vertical: AppSpacing.xs),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      item.isOpen
                          ? LucideIcons.circle
                          : LucideIcons.circleCheck,
                      size: 20,
                      color: item.isOpen ? t.textSecondary : t.positive,
                    ),
                    onPressed: onToggle,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.description,
                          style: item.isOpen
                              ? null
                              : TextStyle(
                                  color: t.textSecondary,
                                  decoration: TextDecoration.lineThrough),
                        ),
                        Text(
                          item.isOpen
                              ? personName
                              : '$personName · recebido ${shortDate(item.receivedAt!)}',
                          style: TextStyle(
                              color: t.textSecondary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Text(formatBrl(item.amount),
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: item.isOpen
                              ? t.textPrimary
                              : t.textSecondary)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
