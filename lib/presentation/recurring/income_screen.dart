import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_text.dart';
import '../providers.dart';
import 'recurring_providers.dart';

/// Renda: default mensal + override por ciclo (renda variável / 13º entra
/// como ajuste do ciclo — decisão da Q5).
class IncomeScreen extends ConsumerStatefulWidget {
  const IncomeScreen({super.key});

  @override
  ConsumerState<IncomeScreen> createState() => _IncomeScreenState();
}

class _IncomeScreenState extends ConsumerState<IncomeScreen> {
  YearMonth? _cycle;

  Future<Money?> _askAmount(
      BuildContext context, String title, Money current) async {
    final controller = TextEditingController(
        text: current.isZero ? '' : formatAmount(current));
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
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

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    if (settings == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }
    final cycle =
        _cycle ??= currentCycle(DateTime.now());
    final income = ref.watch(incomeProvider(cycle)).value ?? const Money(0);
    final isOverridden = income != settings.defaultIncome;
    final repo = ref.read(repositoryProvider);

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Renda'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          GlassCard(
            child: Column(
              children: [
                Text('Renda mensal (padrão)',
                    style: TextStyle(color: t.textSecondary, fontSize: 13)),
                const SizedBox(height: AppSpacing.sm),
                GradientText(
                  formatBrl(settings.defaultIncome),
                  style: const TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextButton.icon(
                  onPressed: () async {
                    final value = await _askAmount(
                        context, 'Renda mensal padrão', settings.defaultIncome);
                    if (value != null) await repo.setDefaultIncome(value);
                  },
                  icon: const Icon(LucideIcons.pencil, size: 16),
                  label: const Text('Editar padrão'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(LucideIcons.chevronLeft),
                onPressed: () => setState(() => _cycle = cycle.previous),
              ),
              Text(cycleTitle(cycle),
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16)),
              IconButton(
                icon: const Icon(LucideIcons.chevronRight),
                onPressed: () => setState(() => _cycle = cycle.next),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: t.surfaceAlt,
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Renda deste ciclo',
                          style: TextStyle(
                              color: t.textSecondary, fontSize: 12)),
                      Text(formatBrl(income),
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 18)),
                      if (isOverridden)
                        Text('ajustada · padrão ${formatBrl(settings.defaultIncome)}',
                            style: TextStyle(
                                color: t.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(LucideIcons.pencil,
                      size: 18, color: t.textSecondary),
                  onPressed: () async {
                    final value = await _askAmount(
                        context, 'Renda de ${cycleLabel(cycle)}', income);
                    if (value != null) {
                      await repo.setIncomeOverride(cycle, value);
                    }
                  },
                ),
                if (isOverridden)
                  IconButton(
                    icon: Icon(LucideIcons.rotateCcw,
                        size: 18, color: t.textSecondary),
                    onPressed: () => repo.clearIncomeOverride(cycle),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
