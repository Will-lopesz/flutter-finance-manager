import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_text.dart';
import '../../domain/invoice_calculator.dart';
import '../../domain/models/credit_card.dart';
import '../providers.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import '../transactions/transactions_screen.dart';

const _monthsPt = [
  'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
  'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
];

/// Override reativo por cartão+ciclo.
final invoiceOverrideProvider =
    StreamProvider.family<Money?, (int, YearMonth)>(
  (ref, key) =>
      ref.watch(repositoryProvider).watchInvoiceOverride(key.$1, key.$2),
);

/// Detalhe da fatura: total (híbrido), navegação ‹ciclo›, lista agrupada por
/// pessoa com destaque pra terceiros, ação de sobrescrever/limpar total.
class InvoiceDetailScreen extends ConsumerStatefulWidget {
  final CreditCard card;
  final YearMonth? initialCycle;
  const InvoiceDetailScreen(
      {super.key, required this.card, this.initialCycle});

  @override
  ConsumerState<InvoiceDetailScreen> createState() =>
      _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends ConsumerState<InvoiceDetailScreen> {
  YearMonth? _cycle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final transactions = ref.watch(transactionsProvider).value ?? [];
    final persons = ref.watch(personsProvider).value ?? [];
    final categories = ref.watch(categoriesProvider).value ?? [];

    if (settings == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }

    // Ciclo inicial = o pedido pelo caller ou o que contém hoje.
    final cycle = _cycle ??= widget.initialCycle ??
        currentCycle(DateTime.now());
    final override =
        ref.watch(invoiceOverrideProvider((widget.card.id, cycle))).value;

    final templates = ref.watch(recurringTemplatesProvider).value ?? [];
    final recurringOverrides =
        ref.watch(recurringOverridesProvider(cycle)).value ?? {};

    final invoice = calculateInvoice(
      card: widget.card,
      cycle: cycle,
      transactions: transactions,
      payday: settings.payday,
      recurringTemplates: templates,
      recurringOverrides: recurringOverrides,
      override: override,
    );

    // Agrupa por pessoa: Eu primeiro, depois alfabético.
    final byPerson = <int, List<InvoiceEntry>>{};
    for (final entry in invoice.entries) {
      byPerson.putIfAbsent(entry.transaction.personId, () => []).add(entry);
    }
    final sortedPersonIds = byPerson.keys.toList()
      ..sort((a, b) {
        final pa = persons.where((p) => p.id == a).firstOrNull;
        final pb = persons.where((p) => p.id == b).firstOrNull;
        if ((pa?.isSelf ?? false) != (pb?.isSelf ?? false)) {
          return (pa?.isSelf ?? false) ? -1 : 1;
        }
        return (pa?.name ?? '').compareTo(pb?.name ?? '');
      });

    return AppScaffold(
      appBar: AppBar(
        title: Text('Fatura ${widget.card.name}'),
        backgroundColor: Colors.transparent,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(LucideIcons.ellipsisVertical, size: 20),
            onSelected: (action) async {
              final repo = ref.read(repositoryProvider);
              if (action == 'override') {
                final value = await _askOverride(context, invoice.total);
                if (value != null) {
                  await repo.setInvoiceOverride(widget.card.id, cycle, value);
                }
              } else if (action == 'clear') {
                await repo.clearInvoiceOverride(widget.card.id, cycle);
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                  value: 'override', child: Text('Sobrescrever total')),
              if (invoice.isOverridden)
                const PopupMenuItem(
                    value: 'clear', child: Text('Voltar pro calculado')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Navegação de ciclo + total (herói).
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: GlassCard(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(LucideIcons.chevronLeft),
                        onPressed: () =>
                            setState(() => _cycle = cycle.previous),
                      ),
                      Column(
                        children: [
                          Text('Ciclo',
                              style: TextStyle(
                                  color: t.textSecondary, fontSize: 12)),
                          Text(
                            '${_monthsPt[cycle.month - 1]} ${cycle.year}',
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(LucideIcons.chevronRight),
                        onPressed: () => setState(() => _cycle = cycle.next),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  GradientText(
                    formatBrl(invoice.total),
                    style: const TextStyle(
                        fontSize: 34, fontWeight: FontWeight.w700),
                  ),
                  if (invoice.isOverridden)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        'total manual · calculado ${formatBrl(invoice.computedTotal)}',
                        style:
                            TextStyle(color: t.textSecondary, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ).animate().fadeIn(duration: 350.ms),
          ),
          Expanded(
            child: invoice.entries.isEmpty
                ? Center(
                    child: Text('Nenhum lançamento neste ciclo',
                        style: TextStyle(color: t.textSecondary)),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md, 0, AppSpacing.md, AppSpacing.lg),
                    children: [
                      for (final personId in sortedPersonIds) ...[
                        _PersonHeader(
                          name: persons
                                  .where((p) => p.id == personId)
                                  .firstOrNull
                                  ?.name ??
                              '?',
                          isSelf: persons
                                  .where((p) => p.id == personId)
                                  .firstOrNull
                                  ?.isSelf ??
                              false,
                          subtotal: sumMoney(
                              byPerson[personId]!.map((e) => e.amount)),
                        ),
                        for (final entry in byPerson[personId]!)
                          _EntryTile(
                            entry: entry,
                            categoryName: categories
                                    .where((c) =>
                                        c.id == entry.transaction.categoryId)
                                    .firstOrNull
                                    ?.name ??
                                '',
                            isThirdParty: !(persons
                                    .where((p) => p.id == personId)
                                    .firstOrNull
                                    ?.isSelf ??
                                true),
                          ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Future<Money?> _askOverride(BuildContext context, Money current) async {
    final controller =
        TextEditingController(text: formatAmount(current));
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sobrescrever total'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [BrlInputFormatter()],
          decoration: const InputDecoration(prefixText: 'R\$ '),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(controller.text),
              child: const Text('Salvar')),
        ],
      ),
    );
    return result == null ? null : tryParseBrl(result);
  }
}

class _PersonHeader extends StatelessWidget {
  final String name;
  final bool isSelf;
  final Money subtotal;

  const _PersonHeader(
      {required this.name, required this.isSelf, required this.subtotal});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Icon(isSelf ? LucideIcons.userCheck : LucideIcons.user,
              size: 16, color: isSelf ? t.accent : t.accentSecondary),
          const SizedBox(width: AppSpacing.sm),
          Text(name,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelf ? t.textPrimary : t.accentSecondary)),
          const Spacer(),
          Text(formatBrl(subtotal),
              style: TextStyle(
                  color: t.textSecondary, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  final InvoiceEntry entry;
  final String categoryName;
  final bool isThirdParty;

  const _EntryTile({
    required this.entry,
    required this.categoryName,
    required this.isThirdParty,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final tx = entry.transaction;
    final title = tx.description.isNotEmpty ? tx.description : categoryName;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: t.surfaceAlt,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        // Destaque visual: borda indigo nos lançamentos de terceiros.
        border: isThirdParty
            ? Border.all(color: t.accentSecondary.withValues(alpha: 0.5))
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                Text(
                  '${tx.date.day.toString().padLeft(2, '0')}/${tx.date.month.toString().padLeft(2, '0')}'
                  '${tx.installmentCount > 1 ? ' · parcela ${entry.installmentNumber}/${tx.installmentCount}' : ''}',
                  style: TextStyle(color: t.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(formatBrl(entry.amount),
              style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
