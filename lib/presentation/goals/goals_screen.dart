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
import '../../domain/goal_calculator.dart';
import '../providers.dart';
import 'goals_providers.dart';

/// Tela "Metas": metas mensais derivadas do salário + pote de patrimônio
/// (marco 6× → objetivo 93×). Só pra pessoa isSelf. Edição dos multiplicadores,
/// saldo-base e âncora do pote. Feedback é visual (v1, sem notificações).
class GoalsScreen extends ConsumerWidget {
  /// Ciclo a exibir. Nulo = ciclo atual (entrada pelo menu).
  final YearMonth? cycle;

  const GoalsScreen({super.key, this.cycle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final cycle = this.cycle ?? currentCycle(DateTime.now());
    final status = ref.watch(goalStatusProvider(cycle));

    if (settings == null || status == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }

    final repo = ref.read(repositoryProvider);

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Metas'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          if (settings.defaultIncome.isZero)
            _InfoBanner(
              t: t,
              text: 'Defina sua renda mensal padrão (menu Renda) pra as metas '
                  'serem calculadas sobre o salário.',
            ),
          // ---- Metas mensais ----
          Padding(
            padding: const EdgeInsets.only(
                left: AppSpacing.sm, bottom: AppSpacing.sm),
            child: Text('Metas do mês · ${cycleTitle(cycle)}',
                style: TextStyle(
                    color: t.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
          _GoalBar(
            t: t,
            label: 'Poupança',
            sublabel: '${_pct(settings.savingsTargetPct)} do salário',
            goal: status.savings,
          ),
          const SizedBox(height: AppSpacing.sm),
          _GoalBar(
            t: t,
            label: 'Gastos fixos',
            sublabel: 'teto ${_pct(settings.fixedCapPct)} do salário',
            goal: status.fixedCap,
          ),
          const SizedBox(height: AppSpacing.sm),
          _GoalBar(
            t: t,
            label: 'Dia-a-dia',
            sublabel: 'teto ${_pct(settings.dailyTargetPct)} do salário',
            goal: status.daily,
          ),
          const SizedBox(height: AppSpacing.lg),

          // ---- Pote de patrimônio ----
          _PotCard(t: t, status: status, cycle: cycle),
          const SizedBox(height: AppSpacing.lg),

          // ---- Configuração ----
          Padding(
            padding: const EdgeInsets.only(
                left: AppSpacing.sm, bottom: AppSpacing.sm),
            child: Text('Configuração',
                style: TextStyle(
                    color: t.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
          Material(
            color: t.surfaceAlt,
            borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            child: Column(
              children: [
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.piggyBank,
                  label: 'Meta de poupança',
                  value: _pct(settings.savingsTargetPct),
                  onTap: () => _editPct(context, ref, 'Meta de poupança (%)',
                      settings.savingsTargetPct, (v) => repo.updateGoalSettings(savingsTargetPct: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.receipt,
                  label: 'Teto de gastos fixos',
                  value: _pct(settings.fixedCapPct),
                  onTap: () => _editPct(context, ref, 'Teto de gastos fixos (%)',
                      settings.fixedCapPct, (v) => repo.updateGoalSettings(fixedCapPct: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.coffee,
                  label: 'Teto de dia-a-dia',
                  value: _pct(settings.dailyTargetPct),
                  onTap: () => _editPct(context, ref, 'Teto de dia-a-dia (%)',
                      settings.dailyTargetPct, (v) => repo.updateGoalSettings(dailyTargetPct: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.flag,
                  label: 'Marco do pote',
                  value: '${settings.milestoneMultiple}× salário',
                  onTap: () => _editMultiple(context, ref, 'Marco (× salário)',
                      settings.milestoneMultiple,
                      (v) => repo.updateGoalSettings(milestoneMultiple: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.target,
                  label: 'Objetivo do pote',
                  value: '${settings.goalMultiple}× salário',
                  onTap: () => _editMultiple(context, ref, 'Objetivo (× salário)',
                      settings.goalMultiple,
                      (v) => repo.updateGoalSettings(goalMultiple: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.wallet,
                  label: 'Saldo-base já guardado',
                  value: formatBrl(settings.investedBase),
                  onTap: () => _editBase(context, ref, settings.investedBase,
                      (v) => repo.updateGoalSettings(investedBase: v)),
                ),
                _ConfigRow(
                  t: t,
                  icon: LucideIcons.calendarRange,
                  label: 'Conta a partir de',
                  value: settings.investedAnchor == null
                      ? 'ciclo atual'
                      : cycleLabel(settings.investedAnchor!),
                  last: true,
                  onTap: () => _editAnchor(context, ref, cycle,
                      settings.investedAnchor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  static String _pct(double v) => '${(v * 100).round()}%';

  Future<void> _editPct(BuildContext context, WidgetRef ref, String title,
      double current, Future<void> Function(double) save) async {
    final result = await _askNumber(context, title, (current * 100).round().toString());
    if (result == null) return;
    final pct = int.tryParse(result);
    if (pct == null || pct < 0) return;
    await save(pct / 100);
  }

  Future<void> _editMultiple(BuildContext context, WidgetRef ref, String title,
      int current, Future<void> Function(int) save) async {
    final result = await _askNumber(context, title, current.toString());
    if (result == null) return;
    final n = int.tryParse(result);
    if (n == null || n <= 0) return;
    await save(n);
  }

  Future<void> _editBase(BuildContext context, WidgetRef ref, Money current,
      Future<void> Function(Money) save) async {
    final controller = TextEditingController(
        text: current.isZero ? '' : formatAmount(current));
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Saldo-base já guardado'),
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
    if (result == null) return;
    final money = tryParseBrl(result);
    if (money != null) await save(money);
  }

  Future<void> _editAnchor(BuildContext context, WidgetRef ref,
      YearMonth current, YearMonth? anchor) async {
    final options = [for (var i = -24; i <= 0; i++) current.plusMonths(i)];
    final picked = await showModalBottomSheet<YearMonth>(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final ym in options.reversed)
              ListTile(
                title: Text(cycleTitle(ym)),
                trailing: anchor == ym
                    ? const Icon(LucideIcons.check, size: 18)
                    : null,
                onTap: () => Navigator.of(ctx).pop(ym),
              ),
          ],
        ),
      ),
    );
    if (picked != null) {
      await ref.read(repositoryProvider).updateGoalSettings(anchor: picked);
    }
  }

  Future<String?> _askNumber(
      BuildContext context, String title, String initial) {
    final controller = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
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
  }
}

class _GoalBar extends StatelessWidget {
  final AppTokens t;
  final String label;
  final String sublabel;
  final MonthlyGoal goal;

  const _GoalBar({
    required this.t,
    required this.label,
    required this.sublabel,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final exceeded = goal.exceeded;
    // Cor pela saúde da meta (3 faixas): verde / âmbar / vermelho.
    final barColor = goalHealthColor(t, goal.health);
    final ratio = goal.ratio.clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: t.surfaceAlt,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(sublabel,
                      style:
                          TextStyle(color: t.textSecondary, fontSize: 12)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${formatBrl(goal.actual)} / ${formatBrl(goal.target)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(
                    goal.isCap
                        ? (exceeded
                            ? 'estourou ${formatBrl(Money(-goal.remaining.cents))}'
                            : 'cabe ${formatBrl(goal.remaining)}')
                        : (exceeded
                            ? 'meta batida ✓'
                            : 'faltam ${formatBrl(goal.remaining)}'),
                    style: TextStyle(
                        color: barColor, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: t.surface,
              color: barColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _PotCard extends StatelessWidget {
  final AppTokens t;
  final GoalStatus status;
  final YearMonth cycle;

  const _PotCard({required this.t, required this.status, required this.cycle});

  @override
  Widget build(BuildContext context) {
    final reached = status.milestoneReached;
    // Antes do marco, a barra mede progresso até o marco; depois, até o objetivo.
    final progress =
        (reached ? status.goalProgress : status.milestoneProgress)
            .clamp(0.0, 1.0);
    // Posição do marco na barra do objetivo (pra sinalizar 6× no caminho a 93×).
    final markerAt = status.goalTarget.cents == 0
        ? 0.0
        : (status.milestoneTarget.cents / status.goalTarget.cents)
            .clamp(0.0, 1.0);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pote de patrimônio',
              style: TextStyle(color: t.textSecondary, fontSize: 13)),
          const SizedBox(height: AppSpacing.xs),
          GradientText(
            formatBrl(status.lockedBalance),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
          ),
          if (!status.openContribution.isZero)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                status.openContribution.isNegative
                    ? 'este ciclo: ${formatBrl(status.openContribution)} '
                        '(pago pela reserva) · fecha ${cycleLabel(cycle.next)}'
                    : 'este ciclo em aberto: '
                        '+${formatBrl(status.openContribution)} '
                        '· fecha ${cycleLabel(cycle.next)}',
                style: TextStyle(color: t.textSecondary, fontSize: 12),
              ),
            ),
          const SizedBox(height: AppSpacing.md),
          // Antes do marco: barra enche até o MARCO (escala = marco), sem traço.
          // Depois do marco: barra enche até o OBJETIVO (escala = objetivo), com
          // o traço marcando onde o marco já ficou pra trás. As duas fases usam
          // escalas diferentes; misturar (preencher na escala do marco e marcar
          // na escala do objetivo) era o que fazia o traço mentir.
          Stack(
            alignment: Alignment.centerLeft,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: t.surfaceAlt,
                  color: reached ? t.positive : t.accent,
                ),
              ),
              if (reached)
                LayoutBuilder(
                  builder: (ctx, c) => Padding(
                    padding: EdgeInsets.only(left: c.maxWidth * markerAt - 1),
                    child: Container(width: 2, height: 14, color: t.textSecondary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                reached
                    ? 'Marco ${formatBrl(status.milestoneTarget)} atingido ✓'
                    : 'Marco: ${formatBrl(status.milestoneTarget)}',
                style: TextStyle(
                    color: reached ? t.positive : t.textSecondary,
                    fontSize: 12,
                    fontWeight: reached ? FontWeight.w600 : FontWeight.w400),
              ),
              Text('Objetivo: ${formatBrl(status.goalTarget)}',
                  style: TextStyle(color: t.textSecondary, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfigRow extends StatelessWidget {
  final AppTokens t;
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool last;

  const _ConfigRow({
    required this.t,
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 20, color: t.accent),
      title: Text(label),
      trailing: Text(value,
          style: TextStyle(color: t.textSecondary, fontSize: 13)),
      onTap: onTap,
      shape: last
          ? null
          : Border(
              bottom:
                  BorderSide(color: t.surface, width: 1)),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  final AppTokens t;
  final String text;
  const _InfoBanner({required this.t, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: t.glow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.info, size: 16, color: t.accent),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(text,
                style: TextStyle(color: t.textPrimary, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
