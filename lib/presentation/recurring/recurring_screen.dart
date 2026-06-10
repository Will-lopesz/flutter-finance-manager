import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../domain/recurring_generator.dart';
import '../providers.dart';
import 'recurring_form_screen.dart';
import 'recurring_providers.dart';

/// Recorrentes do ciclo: navega ‹ciclo›, mostra as instâncias geradas
/// (financiamento já some depois do fim). Tap -> editar valor do ciclo,
/// editar template ou excluir.
class RecurringScreen extends ConsumerStatefulWidget {
  const RecurringScreen({super.key});

  @override
  ConsumerState<RecurringScreen> createState() => _RecurringScreenState();
}

class _RecurringScreenState extends ConsumerState<RecurringScreen> {
  YearMonth? _cycle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final templates = ref.watch(recurringTemplatesProvider).value ?? [];

    if (settings == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }
    final cycle =
        _cycle ??= currentCycle(DateTime.now());
    final overrides =
        ref.watch(recurringOverridesProvider(cycle)).value ?? {};

    final instances = generateRecurring(
      cycle: cycle,
      templates: templates,
      overrides: overrides,
      payday: settings.payday,
    )..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    final total = sumMoney(instances.map((i) => i.amount));

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Recorrentes'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const RecurringFormScreen())),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.chevronLeft),
                  onPressed: () => setState(() => _cycle = cycle.previous),
                ),
                Column(
                  children: [
                    Text(cycleTitle(cycle),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16)),
                    Text('total ${formatBrl(total)}',
                        style: TextStyle(
                            color: t.textSecondary, fontSize: 12)),
                  ],
                ),
                IconButton(
                  icon: const Icon(LucideIcons.chevronRight),
                  onPressed: () => setState(() => _cycle = cycle.next),
                ),
              ],
            ),
          ),
          Expanded(
            child: instances.isEmpty
                ? Center(
                    child: Text(
                        templates.isEmpty
                            ? 'Nenhuma recorrente — toque em +'
                            : 'Nada ativo neste ciclo',
                        style: TextStyle(color: t.textSecondary)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: instances.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, i) {
                      final instance = instances[i];
                      return _InstanceTile(
                        instance: instance,
                        onTap: () =>
                            _showActions(context, instance, cycle),
                      )
                          .animate()
                          .fadeIn(duration: 250.ms, delay: (30 * i).ms)
                          .slideY(begin: 0.06, curve: Curves.easeOut);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showActions(BuildContext context, RecurringInstance instance,
      YearMonth cycle) async {
    final t = Theme.of(context).extension<AppTokens>()!;
    final repo = ref.read(repositoryProvider);
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.surfaceAlt,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(LucideIcons.pencilLine, size: 20),
              title: Text('Editar valor de ${cycleLabel(cycle)}'),
              subtitle: instance.isOverridden
                  ? Text('ajustado · padrão ${formatBrl(instance.template.defaultAmount)}',
                      style: TextStyle(color: t.textSecondary, fontSize: 12))
                  : null,
              onTap: () async {
                Navigator.of(ctx).pop();
                final value =
                    await _askAmount(context, instance.amount);
                if (value != null) {
                  await repo.setRecurringOverride(
                      instance.template.id, cycle, value);
                }
              },
            ),
            if (instance.isOverridden)
              ListTile(
                leading: const Icon(LucideIcons.rotateCcw, size: 20),
                title: const Text('Voltar pro valor padrão'),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  await repo.clearRecurringOverride(
                      instance.template.id, cycle);
                },
              ),
            ListTile(
              leading: const Icon(LucideIcons.pencil, size: 20),
              title: const Text('Editar recorrente'),
              onTap: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) =>
                        RecurringFormScreen(template: instance.template)));
              },
            ),
            ListTile(
              leading: Icon(LucideIcons.trash2, size: 20, color: t.negative),
              title: Text('Excluir recorrente',
                  style: TextStyle(color: t.negative)),
              onTap: () async {
                Navigator.of(ctx).pop();
                await repo.deleteRecurringTemplate(instance.template.id);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<Money?> _askAmount(BuildContext context, Money current) async {
    final controller = TextEditingController(text: formatAmount(current));
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Valor neste ciclo'),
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

class _InstanceTile extends StatelessWidget {
  final RecurringInstance instance;
  final VoidCallback onTap;

  const _InstanceTile({required this.instance, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final template = instance.template;

    return Material(
      color: t.surfaceAlt,
      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(
                template.isSavings
                    ? LucideIcons.piggyBank
                    : template.endCycle != null
                        ? LucideIcons.hourglass
                        : LucideIcons.repeat,
                color: template.isSavings ? t.positive : t.accent,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(template.description,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(
                      'vence ${shortDate(instance.dueDate)}'
                      '${template.endCycle != null ? ' · até ${cycleShort(template.endCycle!)}' : ''}'
                      '${instance.isOverridden ? ' · ajustado' : ''}',
                      style:
                          TextStyle(color: t.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Text(formatBrl(instance.amount),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
