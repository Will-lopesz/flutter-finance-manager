import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_text.dart';
import '../../domain/invoice_calculator.dart';
import '../../domain/month_projector.dart';
import '../../domain/receivables_calculator.dart';
import '../../domain/goal_calculator.dart';
import '../cards/cards_providers.dart';
import '../goals/goals_providers.dart';
import '../goals/goals_screen.dart';
import '../invoices/invoice_detail_screen.dart';
import '../notifications/notification_sync.dart';
import '../menu/menu_screen.dart';
import '../providers.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import '../transactions/transaction_form_screen.dart';
import '../transactions/transactions_screen.dart';

/// Quantos ciclos pra trás/frente o PageView alcança.
const _pastCycles = 24;
const _futureCycles = 36;

/// Cartões com fatura paga no ciclo.
final paidCardsProvider = StreamProvider.family<Set<int>, YearMonth>(
  (ref, cycle) => ref.watch(repositoryProvider).watchPaidCards(cycle),
);

/// Pessoas que já quitaram o ciclo.
final settledPersonsProvider = StreamProvider.family<Set<int>, YearMonth>(
  (ref, cycle) => ref.watch(repositoryProvider).watchSettledPersons(cycle),
);

/// Todas as faturas com valor do ciclo estão pagas?
/// `null` enquanto os dados ainda carregam; usado pra decidir o ciclo inicial.
/// Ciclo sem faturas devolve `false` (não há nada a quitar -> não avança).
final cycleFullyPaidProvider = Provider.family<bool?, YearMonth>((ref, cycle) {
  final settings = ref.watch(settingsProvider).value;
  final cardsA = ref.watch(cardsProvider);
  final txA = ref.watch(transactionsProvider);
  final tmplA = ref.watch(recurringTemplatesProvider);
  final personsA = ref.watch(personsProvider);
  final incomeA = ref.watch(incomeProvider(cycle));
  final paidA = ref.watch(paidCardsProvider(cycle));
  if (settings == null ||
      !cardsA.hasValue ||
      !txA.hasValue ||
      !tmplA.hasValue ||
      !personsA.hasValue ||
      !incomeA.hasValue ||
      !paidA.hasValue) {
    return null;
  }
  final cards = cardsA.value!;
  final persons = personsA.value!;
  final paidCards = paidA.value!;
  final overrides = ref.watch(recurringOverridesProvider(cycle)).value ?? {};
  final selfId = persons.where((p) => p.isSelf).firstOrNull?.id ?? -1;
  final invoiceOverrides = <int, Money>{
    for (final card in cards)
      if (ref.watch(invoiceOverrideProvider((card.id, cycle))).value
          case final Money override)
        card.id: override,
  };
  final budget = projectCycle(
    cycle: cycle,
    income: incomeA.value!,
    cards: cards,
    transactions: txA.value!,
    recurringTemplates: tmplA.value!,
    recurringOverrides: overrides,
    invoiceOverrides: invoiceOverrides,
    payday: settings.payday,
    selfPersonId: selfId,
  );
  final invoices = budget.invoices.where((i) => !i.total.isZero);
  if (invoices.isEmpty) return false;
  return invoices.every((i) => paidCards.contains(i.cardId));
});

/// Home do app: dashboard por ciclo com PageView horizontal.
/// Tudo derivado sob demanda via projectCycle — nada persistido.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final _pageController = PageController(initialPage: _pastCycles);

  /// Já decidimos o ciclo inicial nesta sessão? O avanço pro próximo ciclo
  /// (quando o atual está todo pago) só acontece uma vez, ao abrir.
  bool _landed = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    // Mantém os lembretes agendados em sincronia com os dados.
    ref.watch(notificationSyncProvider);
    if (settings == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }
    final current = currentCycle(DateTime.now());

    // Ao abrir: se o ciclo atual já está todo quitado, abre direto no próximo.
    // Espera os dados carregarem (null) e decide uma única vez.
    if (!_landed) {
      final fullyPaid = ref.watch(cycleFullyPaidProvider(current));
      if (fullyPaid != null) {
        _landed = true;
        if (fullyPaid) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _pageController.hasClients) {
              _pageController.jumpToPage(_pastCycles + 1);
            }
          });
        }
      }
    }

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Meu Bolso'),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.menu, size: 20),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const MenuScreen())),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const TransactionFormScreen())),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: _pastCycles + 1 + _futureCycles,
        itemBuilder: (context, index) {
          final cycle = current.plusMonths(index - _pastCycles);
          return _CyclePage(
            cycle: cycle,
            isCurrent: cycle == current,
            isPast: cycle.compareTo(current) < 0,
          );
        },
      ),
    );
  }
}

class _CyclePage extends ConsumerWidget {
  final YearMonth cycle;
  final bool isCurrent;
  final bool isPast;

  const _CyclePage({
    required this.cycle,
    required this.isCurrent,
    required this.isPast,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final cards = ref.watch(cardsProvider).value ?? [];
    final transactions = ref.watch(transactionsProvider).value ?? [];
    final templates = ref.watch(recurringTemplatesProvider).value ?? [];
    final overrides = ref.watch(recurringOverridesProvider(cycle)).value ?? {};
    final income = ref.watch(incomeProvider(cycle)).value ?? const Money(0);
    final persons = ref.watch(personsProvider).value ?? [];

    if (settings == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final selfId =
        persons.where((p) => p.isSelf).firstOrNull?.id ?? -1;

    // Overrides de fatura de cada cartão neste ciclo.
    final invoiceOverrides = <int, Money>{
      for (final card in cards)
        if (ref.watch(invoiceOverrideProvider((card.id, cycle))).value
            case final Money override)
          card.id: override,
    };

    final budget = projectCycle(
      cycle: cycle,
      income: income,
      cards: cards,
      transactions: transactions,
      recurringTemplates: templates,
      recurringOverrides: overrides,
      invoiceOverrides: invoiceOverrides,
      payday: settings.payday,
      selfPersonId: selfId,
    );

    // A receber por pessoa + status de reconciliação do ciclo.
    final receivables = calculateReceivables(
      cycle: cycle,
      transactions: transactions,
      cards: cards,
      recurringTemplates: templates,
      recurringOverrides: overrides,
      payday: settings.payday,
      selfPersonId: selfId,
    );
    final paidCards = ref.watch(paidCardsProvider(cycle)).value ?? const {};
    final settledPersons =
        ref.watch(settledPersonsProvider(cycle)).value ?? const {};

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        // Cabeçalho do ciclo
        Center(
          child: Column(
            children: [
              Text(
                cycleTitle(cycle),
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              Text(
                isCurrent ? 'ciclo atual' : 'desliza pra navegar',
                style: TextStyle(color: t.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        // Herói: posso gastar
        GlassCard(
          child: Column(
            children: [
              Text('Posso gastar',
                  style: TextStyle(color: t.textSecondary, fontSize: 13)),
              const SizedBox(height: AppSpacing.sm),
              GradientText(
                formatBrl(budget.spendable),
                gradient: budget.spendable.isNegative
                    ? LinearGradient(colors: [t.negative, t.negative])
                    : null,
                style:
                    const TextStyle(fontSize: 38, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _MiniStat(label: 'renda', value: budget.income),
                  _MiniStat(label: 'gastos', value: budget.selfSpending),
                  _MiniStat(label: 'poupança', value: budget.savings),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
        // Resumo das metas — ciclo atual e futuros (planejar parcelas à frente).
        if (!isPast) ...[
          const SizedBox(height: AppSpacing.md),
          if (ref.watch(goalStatusProvider(cycle)) case final GoalStatus s)
            _GoalsSummary(status: s, cycle: cycle),
        ],
        if (!budget.endingReleases.isZero) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: t.positive.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              border:
                  Border.all(color: t.positive.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(LucideIcons.trendingUp, size: 18, color: t.positive),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Parcelas terminando: ${formatBrl(budget.endingReleases)} '
                    'liberam a partir de ${cycleLabel(cycle.next)}',
                    style: TextStyle(color: t.positive, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],
        // A receber — quanto cobrar de cada pessoa neste ciclo.
        if (receivables.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text('A receber',
              style: TextStyle(
                  color: t.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.sm),
          for (final entry in receivables.entries)
            _ReceivableTile(
              personName: persons
                      .where((p) => p.id == entry.key)
                      .firstOrNull
                      ?.name ??
                  '?',
              amount: entry.value,
              settled: settledPersons.contains(entry.key),
              onToggle: (value) => ref
                  .read(repositoryProvider)
                  .setReceived(entry.key, cycle, value),
            ),
        ],
        const SizedBox(height: AppSpacing.lg),
        // Faturas dos cartões
        if (budget.invoices.any((i) => !i.total.isZero)) ...[
          Text('Faturas',
              style: TextStyle(
                  color: t.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.sm),
          for (final invoice in budget.invoices)
            if (!invoice.total.isZero)
              _InvoiceTile(
                invoice: invoice,
                cardName: cards
                        .where((c) => c.id == invoice.cardId)
                        .firstOrNull
                        ?.name ??
                    '?',
                paid: paidCards.contains(invoice.cardId),
                onTogglePaid: (value) => ref
                    .read(repositoryProvider)
                    .setInvoicePaid(invoice.cardId, cycle, value),
                onTap: () {
                  final card = cards
                      .where((c) => c.id == invoice.cardId)
                      .firstOrNull;
                  if (card != null) {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => InvoiceDetailScreen(
                            card: card, initialCycle: cycle)));
                  }
                },
              ),
          const SizedBox(height: AppSpacing.lg),
        ],
        // Contas a pagar (recorrentes do ciclo)
        if (budget.recurring.isNotEmpty) ...[
          Text('Contas do ciclo',
              style: TextStyle(
                  color: t.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.sm),
          for (final instance in budget.recurring)
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: t.surfaceAlt,
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              ),
              child: Row(
                children: [
                  Icon(
                    instance.template.isSavings
                        ? LucideIcons.piggyBank
                        : LucideIcons.repeat,
                    size: 18,
                    color: instance.template.isSavings
                        ? t.positive
                        : t.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(instance.template.description),
                        Text('vence ${shortDate(instance.dueDate)}',
                            style: TextStyle(
                                color: t.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  Text(formatBrl(instance.amount),
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
        ],
        const SizedBox(height: 80), // espaço pro FAB
      ],
    );
  }
}

/// Resumo compacto das metas no dashboard: 3 chips de meta + linha do pote.
/// Consome o GoalStatus do goal_calculator; toque abre a tela de Metas.
class _GoalsSummary extends StatelessWidget {
  final GoalStatus status;
  final YearMonth cycle;
  const _GoalsSummary({required this.status, required this.cycle});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Material(
      color: t.surfaceAlt,
      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => GoalsScreen(cycle: cycle))),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.target, size: 16, color: t.accent),
                  const SizedBox(width: AppSpacing.sm),
                  Text('Metas',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 13)),
                  const Spacer(),
                  Icon(LucideIcons.chevronRight,
                      size: 16, color: t.textSecondary),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  _GoalRing(t: t, label: 'Poupança', goal: status.savings),
                  const SizedBox(width: AppSpacing.sm),
                  _GoalRing(t: t, label: 'Dia-a-dia', goal: status.daily),
                  const SizedBox(width: AppSpacing.sm),
                  _GoalRing(t: t, label: 'Fixos', goal: status.fixedCap),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _PoteStat(
                    t: t,
                    label: 'Pote',
                    value: status.lockedBalance,
                  ),
                  _PoteStat(
                    t: t,
                    label: status.milestoneReached ? 'Objetivo' : 'Marco',
                    value: status.milestoneReached
                        ? status.goalTarget
                        : status.milestoneTarget,
                    muted: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Valor do pote/marco na linha-resumo do dashboard (rótulo em cima, valor
/// grande embaixo). Usado num Row com spaceAround.
class _PoteStat extends StatelessWidget {
  final AppTokens t;
  final String label;
  final Money value;
  final bool muted;
  const _PoteStat({
    required this.t,
    required this.label,
    required this.value,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: t.textSecondary, fontSize: 12)),
        const SizedBox(height: 2),
        Text(
          formatBrl(value),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: muted ? t.textSecondary : t.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Anel de meta: progresso (ratio) em volta, valor realizado no centro
/// (R$ na linha de cima, valor embaixo, fonte pequena). Cor pela saúde.
class _GoalRing extends StatelessWidget {
  final AppTokens t;
  final String label;
  final MonthlyGoal goal;
  const _GoalRing({required this.t, required this.label, required this.goal});

  @override
  Widget build(BuildContext context) {
    final color = goalHealthColor(t, goal.health);
    return Expanded(
      child: Column(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: goal.ratio.clamp(0.0, 1.0),
                    strokeWidth: 5,
                    backgroundColor: t.surface,
                    valueColor: AlwaysStoppedAnimation(color),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('R\$',
                        style: TextStyle(
                            color: t.textSecondary,
                            fontSize: 8,
                            height: 1)),
                    Text(formatAmount(goal.actual),
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            height: 1.1)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(label,
              style: TextStyle(color: t.textSecondary, fontSize: 11)),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final Money value;

  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Column(
      children: [
        Text(label, style: TextStyle(color: t.textSecondary, fontSize: 12)),
        Text(formatBrl(value),
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 14)),
      ],
    );
  }
}

class _InvoiceTile extends StatelessWidget {
  final Invoice invoice;
  final String cardName;
  final bool paid;
  final ValueChanged<bool> onTogglePaid;
  final VoidCallback onTap;

  const _InvoiceTile({
    required this.invoice,
    required this.cardName,
    required this.paid,
    required this.onTogglePaid,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Container(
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
                // Toggle "fatura paga" (um toque).
                IconButton(
                  icon: Icon(
                    paid ? LucideIcons.circleCheck : LucideIcons.circle,
                    size: 20,
                    color: paid ? t.positive : t.textSecondary,
                  ),
                  onPressed: () => onTogglePaid(!paid),
                ),
                Expanded(
                  child: Text(
                    cardName,
                    style: paid
                        ? TextStyle(
                            color: t.textSecondary,
                            decoration: TextDecoration.lineThrough)
                        : null,
                  ),
                ),
                Text(formatBrl(invoice.total),
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: paid ? t.textSecondary : t.textPrimary)),
                const SizedBox(width: AppSpacing.sm),
                Icon(LucideIcons.chevronRight,
                    size: 16, color: t.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReceivableTile extends StatelessWidget {
  final String personName;
  final Money amount;
  final bool settled;
  final ValueChanged<bool> onToggle;

  const _ReceivableTile({
    required this.personName,
    required this.amount,
    required this.settled,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        color: t.surfaceAlt,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        border: Border.all(
            color: settled
                ? t.positive.withValues(alpha: 0.4)
                : t.accentSecondary.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.user,
              size: 18, color: settled ? t.positive : t.accentSecondary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              personName,
              style: settled
                  ? TextStyle(
                      color: t.textSecondary,
                      decoration: TextDecoration.lineThrough)
                  : null,
            ),
          ),
          Text(formatBrl(amount),
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: settled ? t.textSecondary : t.textPrimary)),
          // Toggle "pagou" — quita o ciclo da pessoa de uma vez.
          TextButton(
            onPressed: () => onToggle(!settled),
            child: Text(settled ? 'pagou ✓' : 'pagou?',
                style: TextStyle(
                    color: settled ? t.positive : t.accent, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
