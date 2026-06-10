import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/gradient_text.dart';
import '../../core/widgets/picker_field.dart';
import '../cards/card_form_screen.dart';
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../recurring/recurring_form_screen.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import '../transactions/transaction_form_screen.dart';

/// Onboarding: começa a usar a partir do ciclo atual, sem importar histórico.
/// Passos: ciclo/renda -> cartões (sugestões) -> recorrentes ->
/// parcelas em aberto. Tudo pulável; concluir seta a flag e nunca repete.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  var _step = 0;
  static const _totalSteps = 5;

  /// Sugestões rápidas de cartões populares (atalho no onboarding).
  static const _suggestedCards = [
    'Nubank',
    'Inter',
    'C6 Bank',
    'PicPay',
    'Mercado Pago',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(repositoryProvider).updateSettings(onboardingDone: true);
  }

  void _next() {
    if (_step == _totalSteps - 1) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;

    return AppScaffold(
      body: Column(
        children: [
          const SizedBox(height: AppSpacing.lg),
          GradientText(
            'Meu Bolso',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: AppSpacing.sm),
          // indicador de passos
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _totalSteps; i++)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _step ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i <= _step ? t.accent : t.surfaceAlt,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (i) => setState(() => _step = i),
              children: const [
                _StepCycleIncome(),
                _StepCards(),
                _StepAccounts(), // antes das recorrentes: boleto precisa de conta
                _StepRecurring(),
                _StepOpenInstallments(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                TextButton(
                  onPressed: _finish,
                  child: Text(
                    'Pular tudo',
                    style: TextStyle(color: t.textSecondary),
                  ),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _next,
                  icon: Icon(
                    _step == _totalSteps - 1
                        ? LucideIcons.check
                        : LucideIcons.arrowRight,
                  ),
                  label: Text(
                    _step == _totalSteps - 1 ? 'Concluir' : 'Próximo',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: t.accent,
                    foregroundColor: t.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Passo 1: dia de pagamento + renda default.
class _StepCycleIncome extends ConsumerWidget {
  const _StepCycleIncome();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final repo = ref.read(repositoryProvider);
    if (settings == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Seu ciclo',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'O app organiza tudo pelo dia em que você recebe — não por mês de '
          'calendário. Tudo que vence entre um pagamento e o próximo pertence '
          'ao mesmo ciclo.',
          style: TextStyle(color: t.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: AppSpacing.lg),
        PickerFormField<int>(
          key: ValueKey('ob_payday_${settings.payday}'),
          label: 'Dia em que você recebe',
          sheetTitle: 'Dia do pagamento',
          prefixIcon: LucideIcons.calendarCheck,
          initialValue: settings.payday,
          options: [
            for (var d = 1; d <= 31; d++)
              PickerOption(value: d, label: 'Dia $d'),
          ],
          onChanged: (d) => repo.updateSettings(payday: d),
        ),
        const SizedBox(height: AppSpacing.md),
        GlassCard(
          glow: false,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Renda mensal padrão',
                  style: TextStyle(color: t.textSecondary),
                ),
              ),
              TextButton(
                onPressed: () async {
                  final controller = TextEditingController(
                    text: settings.defaultIncome.isZero
                        ? ''
                        : formatAmount(settings.defaultIncome),
                  );
                  final saved = await showDialog<String>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Renda mensal'),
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
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.of(ctx).pop(controller.text),
                          child: const Text('Salvar'),
                        ),
                      ],
                    ),
                  );
                  final amount = saved == null ? null : tryParseBrl(saved);
                  if (amount != null) await repo.setDefaultIncome(amount);
                },
                child: Text(
                  settings.defaultIncome.isZero
                      ? 'definir'
                      : formatBrl(settings.defaultIncome),
                  style: TextStyle(color: t.accent),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Passo 2: cartões (sugestões rápidas).
class _StepCards extends ConsumerWidget {
  const _StepCards();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final cards = ref.watch(cardsProvider).value ?? [];
    final existing = cards.map((c) => c.name).toSet();

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Seus cartões',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Toque pra adicionar as sugestões (fechamento/vencimento padrão — '
          'ajuste depois em Cartões) ou crie manualmente.',
          style: TextStyle(color: t.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final name in _OnboardingScreenState._suggestedCards)
              FilterChip(
                label: Text(name),
                selected: existing.contains(name),
                selectedColor: t.glow,
                checkmarkColor: t.accent,
                onSelected: (selected) async {
                  final repo = ref.read(repositoryProvider);
                  if (selected && !existing.contains(name)) {
                    await repo.upsertCard(
                      name: name,
                      closingDay: 10,
                      dueDay: 10,
                    );
                  } else if (!selected) {
                    final card = cards.where((c) => c.name == name).firstOrNull;
                    if (card != null) await repo.deleteCard(card.id);
                  }
                },
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const CardFormScreen())),
          icon: const Icon(LucideIcons.plus, size: 18),
          label: const Text('Adicionar manualmente'),
        ),
        // Lista viva: TUDO que foi adicionado (sugeridos + manuais).
        if (cards.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Adicionados (${cards.length})',
            style: TextStyle(
              color: t.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final card in cards)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(LucideIcons.check, size: 16, color: t.positive),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(card.name)),
                  Text(
                    'fecha ${card.closingDay} · vence ${card.dueDay}',
                    style: TextStyle(color: t.textSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

/// Passo 3: contas (origem de boleto/pix — contas e impostos precisam disso).
class _StepAccounts extends ConsumerStatefulWidget {
  const _StepAccounts();

  @override
  ConsumerState<_StepAccounts> createState() => _StepAccountsState();
}

class _StepAccountsState extends ConsumerState<_StepAccounts> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    await ref.read(repositoryProvider).upsertAccount(name: name);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final accounts = ref.watch(accountsProvider).value ?? [];

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Suas contas',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'De onde sai pix, débito e boleto (contas, aluguel, água...). '
          'Só um rótulo — o app não rastreia saldo.',
          style: TextStyle(color: t.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'ex: Nu Conta, Inter',
                ),
                onSubmitted: (_) => _add(),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            IconButton.filled(
              onPressed: _add,
              icon: const Icon(LucideIcons.plus, size: 18),
              style: IconButton.styleFrom(
                backgroundColor: t.accent,
                foregroundColor: t.surface,
              ),
            ),
          ],
        ),
        if (accounts.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Adicionadas (${accounts.length})',
            style: TextStyle(
              color: t.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final account in accounts)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(LucideIcons.check, size: 16, color: t.positive),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(account.name)),
                  IconButton(
                    icon: Icon(
                      LucideIcons.trash2,
                      size: 16,
                      color: t.textSecondary,
                    ),
                    onPressed: () =>
                        ref.read(repositoryProvider).deleteAccount(account.id),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

/// Passo 3: recorrentes (aluguel, contas da casa, financiamento, poupança).
class _StepRecurring extends ConsumerWidget {
  const _StepRecurring();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final templates = ref.watch(recurringTemplatesProvider).value ?? [];

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Contas recorrentes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Aluguel, água, energia, impostos, assinaturas, financiamentos (com '
          'fim) e aportes de poupança. Cadastre uma vez; aparecem em todo '
          'ciclo sozinhas.',
          style: TextStyle(color: t.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final template in templates)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              children: [
                Icon(LucideIcons.check, size: 16, color: t.positive),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(template.description)),
                Text(
                  formatBrl(template.defaultAmount),
                  style: TextStyle(color: t.textSecondary),
                ),
              ],
            ),
          ),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const RecurringFormScreen()),
          ),
          icon: const Icon(LucideIcons.plus, size: 18),
          label: const Text('Adicionar recorrente'),
        ),
      ],
    );
  }
}

/// Passo 4: parcelas em aberto (sem importar histórico antigo).
class _StepOpenInstallments extends ConsumerWidget {
  const _StepOpenInstallments();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text(
          'Parcelas em aberto',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Compras parceladas que ainda estão rolando (ex: Havan, faltam '
          '5x de R\$ 48). Lance com a DATA ORIGINAL da compra e o número '
          'TOTAL de parcelas — o app distribui: as antigas caem nos ciclos '
          'passados e só as restantes pesam daqui pra frente.',
          style: TextStyle(color: t.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: AppSpacing.lg),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const TransactionFormScreen()),
          ),
          icon: const Icon(LucideIcons.plus, size: 18),
          label: const Text('Lançar parcela em aberto'),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Sem importação automática — você começa do ciclo atual '
          '(decisão de escopo).',
          style: TextStyle(color: t.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}
