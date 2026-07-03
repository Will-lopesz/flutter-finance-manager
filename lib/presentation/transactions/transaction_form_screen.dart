import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/picker_field.dart';
import '../../domain/billing_cycle_resolver.dart';
import '../../domain/goal_calculator.dart';
import '../../domain/installment_scheduler.dart';
import '../../domain/models/transaction.dart' as domain;
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../recurring/recurring_providers.dart';
import '../registry/registry_providers.dart';
import 'transactions_screen.dart';

const _monthsPt = [
  'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
  'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
];

String _cycleLabel(YearMonth ym) => '${_monthsPt[ym.month - 1]}/${ym.year}';

/// Form de lançamento à vista (fatia 3). Ao escolher cartão + data, mostra em
/// qual fatura cai (fechamento) e qual ciclo paga (vencimento) — ao vivo.
class TransactionFormScreen extends ConsumerStatefulWidget {
  final domain.Transaction? transaction;
  const TransactionFormScreen({super.key, this.transaction});

  @override
  ConsumerState<TransactionFormScreen> createState() =>
      _TransactionFormScreenState();
}

class _TransactionFormScreenState
    extends ConsumerState<TransactionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _descriptionController;
  late domain.SourceType _sourceType;
  int? _sourceId;
  int? _categoryId;
  int? _personId;
  late DateTime _date;
  late int _installmentCount;
  InstallmentInputMode _inputMode = InstallmentInputMode.total;
  late bool _isSavings;
  late bool _savingsCountsToGoal;

  @override
  void initState() {
    super.initState();
    final tx = widget.transaction;
    _amountController = TextEditingController(
        text: tx == null ? '' : formatAmount(tx.amount));
    _descriptionController =
        TextEditingController(text: tx?.description ?? '');
    _sourceType = tx?.sourceType ?? domain.SourceType.card;
    _sourceId = tx?.sourceId;
    _categoryId = tx?.categoryId;
    _personId = tx?.personId;
    _date = tx?.date ?? DateTime.now();
    // Edição sempre mostra o TOTAL armazenado (modo total).
    _installmentCount = tx?.installmentCount ?? 1;
    _isSavings = tx?.isSavings ?? false;
    _savingsCountsToGoal = tx?.savingsCountsToGoal ?? true;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Total armazenado é SEMPRE o total da compra: modo por-parcela
  /// multiplica antes de salvar (parcelas são derivadas, nunca persistidas).
  Money? get _totalAmount {
    final parsed = tryParseBrl(_amountController.text);
    if (parsed == null) return null;
    return _inputMode == InstallmentInputMode.perInstallment
        ? Money(parsed.cents * _installmentCount)
        : parsed;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_sourceId == null || _categoryId == null || _personId == null) return;

    // Compra parcelada ocupa o teto de gastos fixos enquanto dura. Se estourar
    // o teto em algum ciclo, avisa (não bloqueia) antes de confirmar. Só em
    // lançamento novo de cartão parcelado, do próprio usuário, com renda
    // definida (edição não recheca pra não duplicar a compra na projeção).
    if (widget.transaction == null &&
        _sourceType == domain.SourceType.card &&
        _installmentCount > 1 &&
        !_isSavings) {
      final settings = ref.read(settingsProvider).value;
      final persons = ref.read(personsProvider).value ?? const [];
      final selfId = persons.where((p) => p.isSelf).firstOrNull?.id ?? -1;
      if (settings != null &&
          _personId == selfId &&
          !settings.defaultIncome.isZero) {
        final fixedCap = Money(
            (settings.defaultIncome.cents * settings.fixedCapPct).round());
        final prospective = domain.Transaction(
          id: 1 << 30, // sentinela positivo: não colide com ids reais
          amount: _totalAmount!,
          sourceType: _sourceType,
          sourceId: _sourceId!,
          categoryId: _categoryId!,
          description: _descriptionController.text.trim(),
          personId: _personId!,
          date: _date,
          installmentCount: _installmentCount,
        );
        final over = installmentCyclesOverFixedCap(
          prospective: prospective,
          fixedCap: fixedCap,
          income: settings.defaultIncome,
          cards: ref.read(cardsProvider).value ?? const [],
          existingTransactions: ref.read(transactionsProvider).value ?? const [],
          recurringTemplates:
              ref.read(recurringTemplatesProvider).value ?? const [],
          recurringOverrides: const {},
          invoiceOverrides: const {},
          payday: settings.payday,
          selfPersonId: selfId,
        );
        if (over.isNotEmpty) {
          if (!mounted) return;
          final proceed = await _confirmOverFixedCap(over, fixedCap);
          if (proceed != true) return;
        }
      }
    }

    await ref.read(repositoryProvider).upsertTransaction(
          id: widget.transaction?.id,
          amount: _totalAmount!,
          sourceType: _sourceType,
          sourceId: _sourceId!,
          categoryId: _categoryId!,
          description: _descriptionController.text.trim(),
          personId: _personId!,
          date: _date,
          installmentCount:
              _sourceType == domain.SourceType.card ? _installmentCount : 1,
          isSavings: _isSavings,
          savingsCountsToGoal: _savingsCountsToGoal,
        );
    if (mounted) Navigator.of(context).pop();
  }

  /// Aviso (não-bloqueante) de estouro do teto de gastos fixos pela parcela.
  Future<bool?> _confirmOverFixedCap(
      List<YearMonth> cycles, Money fixedCap) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final lista = cycles.map(_cycleLabel).join(', ');
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Estoura o teto de gastos fixos'),
        content: Text(
          'Esta compra parcelada faz seus gastos fixos passarem do teto '
          '(${formatBrl(fixedCap)}) em: $lista.\n\n'
          'Parcelas ocupam o teto enquanto duram. Quer lançar mesmo assim?',
          style: TextStyle(color: t.textSecondary),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Lançar mesmo assim')),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) setState(() => _date = picked);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final cards = ref.watch(cardsProvider).value ?? [];
    final accounts = ref.watch(accountsProvider).value ?? [];
    final categories = ref.watch(categoriesProvider).value ?? [];
    final persons = ref.watch(personsProvider).value ?? [];
    final settings = ref.watch(settingsProvider).value;

    // default: pessoa "Eu"
    if (_personId == null && persons.isNotEmpty) {
      _personId = persons.firstWhere((p) => p.isSelf).id;
    }

    return AppScaffold(
      appBar: AppBar(
        title: Text(widget.transaction == null
            ? 'Novo lançamento'
            : 'Editar lançamento'),
        backgroundColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TextFormField(
              controller: _amountController,
              autofocus: widget.transaction == null,
              keyboardType: TextInputType.number,
              inputFormatters: [BrlInputFormatter()],
              onChanged: (_) => setState(() {}), // prévia ao vivo
              decoration: InputDecoration(
                labelText: _installmentCount > 1
                    ? (_inputMode == InstallmentInputMode.total
                        ? 'Valor total'
                        : 'Valor da parcela')
                    : 'Valor',
                prefixText: 'R\$ ',
                hintText: '0,00',
              ),
              validator: (v) {
                final parsed = tryParseBrl(v ?? '');
                if (parsed == null) return 'Informe o valor';
                if (parsed.isZero) return 'Valor não pode ser zero';
                return null;
              },
            ),
            // Parcelamento: só pra cartão (boleto parcelado vira recorrente
            // com fim na fatia 6).
            if (_sourceType == domain.SourceType.card) ...[
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: PickerFormField<int>(
                      key: ValueKey('inst_$_installmentCount'),
                      label: 'Parcelas',
                      sheetTitle: 'Número de parcelas',
                      prefixIcon: LucideIcons.layers,
                      initialValue: _installmentCount,
                      options: [
                        const PickerOption(value: 1, label: 'À vista (1x)'),
                        for (var n = 2; n <= 48; n++)
                          PickerOption(value: n, label: '${n}x'),
                      ],
                      onChanged: (n) => setState(() => _installmentCount = n),
                    ),
                  ),
                  if (_installmentCount > 1) ...[
                    const SizedBox(width: AppSpacing.sm),
                    SegmentedButton<InstallmentInputMode>(
                      style: const ButtonStyle(
                          visualDensity: VisualDensity.compact),
                      segments: const [
                        ButtonSegment(
                            value: InstallmentInputMode.total,
                            label: Text('Total')),
                        ButtonSegment(
                            value: InstallmentInputMode.perInstallment,
                            label: Text('Parcela')),
                      ],
                      selected: {_inputMode},
                      onSelectionChanged: (s) =>
                          setState(() => _inputMode = s.first),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            SegmentedButton<domain.SourceType>(
              segments: const [
                ButtonSegment(
                  value: domain.SourceType.card,
                  icon: Icon(LucideIcons.creditCard, size: 16),
                  label: Text('Cartão'),
                ),
                ButtonSegment(
                  value: domain.SourceType.account,
                  icon: Icon(LucideIcons.landmark, size: 16),
                  label: Text('Conta'),
                ),
                ButtonSegment(
                  value: domain.SourceType.reserve,
                  icon: Icon(LucideIcons.shield, size: 16),
                  label: Text('Saque reserva'),
                ),
              ],
              selected: {_sourceType},
              onSelectionChanged: (s) => setState(() {
                _sourceType = s.first;
                if (_sourceType == domain.SourceType.reserve) {
                  // Saque de reserva é dinheiro seu: sem origem a escolher,
                  // sempre seu, à vista, e não é "poupança". Default: reserva
                  // da meta (abate o pote); toggle troca pra externa.
                  _sourceId = 0; // sentinela: reserva não tem id de origem
                  _personId =
                      persons.where((p) => p.isSelf).firstOrNull?.id ?? _personId;
                  _installmentCount = 1;
                  _isSavings = false;
                  _savingsCountsToGoal = true;
                } else {
                  _sourceId = null; // origem muda de lista
                }
              }),
            ),
            const SizedBox(height: AppSpacing.md),
            if (_sourceType != domain.SourceType.reserve) ...[
              PickerFormField<int>(
                key: ValueKey(_sourceType), // reseta ao trocar o tipo
                label:
                    _sourceType == domain.SourceType.card ? 'Cartão' : 'Conta',
                sheetTitle: _sourceType == domain.SourceType.card
                    ? 'Escolher cartão'
                    : 'Escolher conta',
                prefixIcon: _sourceType == domain.SourceType.card
                    ? LucideIcons.creditCard
                    : LucideIcons.landmark,
                initialValue: _sourceId,
                options: [
                  if (_sourceType == domain.SourceType.card)
                    for (final c in cards)
                      PickerOption(
                          value: c.id,
                          label: c.name,
                          icon: LucideIcons.creditCard)
                  else
                    for (final a in accounts)
                      PickerOption(
                          value: a.id,
                          label: a.name,
                          icon: LucideIcons.landmark),
                ],
                onChanged: (v) => setState(() => _sourceId = v),
                validator: (v) => v == null ? 'Escolha a origem' : null,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            PickerFormField<int>(
              label: 'Categoria',
              sheetTitle: 'Escolher categoria',
              prefixIcon: LucideIcons.tag,
              initialValue: _categoryId,
              options: [
                for (final c in categories)
                  PickerOption(
                      value: c.id, label: c.name, icon: LucideIcons.tag),
              ],
              onChanged: (v) => setState(() => _categoryId = v),
              validator: (v) => v == null ? 'Escolha a categoria' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            // Pessoa: 4 opções -> chips na tela, sem sheet. Reserva é sempre
            // sua (abate do seu pote), então o seletor some.
            if (_sourceType != domain.SourceType.reserve) ...[
              Text('De quem é',
                  style: TextStyle(color: t.textSecondary, fontSize: 13)),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final p in persons)
                    ChoiceChip(
                      label: Text(p.name),
                      selected: _personId == p.id,
                      onSelected: (_) => setState(() => _personId = p.id),
                      selectedColor: t.glow,
                      labelStyle: TextStyle(
                          color:
                              _personId == p.id ? t.accent : t.textSecondary),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusPill),
                        side: BorderSide(
                            color: _personId == p.id
                                ? t.accent
                                : t.textSecondary.withValues(alpha: 0.3)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            TextFormField(
              controller: _descriptionController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Descrição (opcional)',
                hintText: 'ex: Havan, tênis',
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            // Poupança não se aplica a saque de reserva (já é saída de dinheiro).
            if (_sourceType != domain.SourceType.reserve) ...[
              SwitchListTile(
                value: _isSavings,
                onChanged: (v) => setState(() => _isSavings = v),
                title: const Text('É poupança'),
                subtitle: Text('Aporte avulso (Caixinha/Reserva)',
                    style: TextStyle(color: t.textSecondary, fontSize: 12)),
                activeTrackColor: t.accent,
                contentPadding: EdgeInsets.zero,
              ),
              if (_isSavings)
                SwitchListTile(
                  value: _savingsCountsToGoal,
                  onChanged: (v) => setState(() => _savingsCountsToGoal = v),
                  title: const Text('Conta pra meta de patrimônio'),
                  subtitle: Text(
                      'Soma no pote (6×/93×). Desligue se a reserva é '
                      'pra outro motivo.',
                      style: TextStyle(color: t.textSecondary, fontSize: 12)),
                  activeTrackColor: t.accent,
                  contentPadding: EdgeInsets.zero,
                ),
            ],
            // Saque de reserva: de qual reserva saiu o dinheiro.
            // Ligado = reserva no app (abate o pote das Metas).
            // Desligado = reserva externa (só registra, não mexe em nada).
            if (_sourceType == domain.SourceType.reserve)
              SwitchListTile(
                value: _savingsCountsToGoal,
                onChanged: (v) => setState(() => _savingsCountsToGoal = v),
                title: const Text('Saiu da reserva da meta (no app)'),
                subtitle: Text(
                    _savingsCountsToGoal
                        ? 'Abate do pote de patrimônio (6×/93×).'
                        : 'Reserva externa (fora do app): só registra, não '
                            'abate o pote nem entra em nenhum saldo.',
                    style: TextStyle(color: t.textSecondary, fontSize: 12)),
                activeTrackColor: t.accent,
                contentPadding: EdgeInsets.zero,
              ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(LucideIcons.calendar, size: 18),
              label: Text(
                  '${_date.day.toString().padLeft(2, '0')}/${_date.month.toString().padLeft(2, '0')}/${_date.year}'),
            ),
            const SizedBox(height: AppSpacing.md),
            // Resolução ao vivo: fatura (fechamento) + ciclo (vencimento).
            if (settings != null) _buildCycleInfo(t, cards, settings.payday),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(LucideIcons.check),
              label: Text(widget.transaction == null ? 'Lançar' : 'Salvar'),
              style: FilledButton.styleFrom(
                backgroundColor: t.accent,
                foregroundColor: t.surface,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCycleInfo(AppTokens t, List cards, int payday) {
    final lines = <String>[];
    if (_sourceType == domain.SourceType.reserve) {
      final cycle = cycleForDueDate(_date, payday: payday);
      if (_savingsCountsToGoal) {
        lines.add('Saque da reserva da meta · abate o pote de patrimônio · '
            'ciclo ${_cycleLabel(cycle)}');
        lines.add('Não entra no "posso gastar" do mês.');
      } else {
        lines.add('Saque de reserva externa (fora do app) · '
            'ciclo ${_cycleLabel(cycle)}');
        lines.add('Só registro: não abate o pote, não mexe em faturas '
            'nem no "posso gastar".');
      }
    } else if (_sourceType == domain.SourceType.account) {
      final cycle = cycleForDueDate(_date, payday: payday);
      lines.add('Sai do ciclo ${_cycleLabel(cycle)}');
    } else if (_sourceId != null) {
      final card = cards.where((c) => c.id == _sourceId).firstOrNull;
      if (card != null) {
        final r = resolveBillingCycle(
          purchaseDate: _date,
          closingDay: card.closingDay,
          dueDay: card.dueDay,
          payday: payday,
        );
        lines.add('Fatura de ${_cycleLabel(r.statementMonth)} · '
            'você paga no ciclo ${_cycleLabel(r.cycle)} '
            '(vence ${r.dueDate.day.toString().padLeft(2, '0')}/${r.dueDate.month.toString().padLeft(2, '0')})');

        // Prévia da distribuição das parcelas (derivada, ao vivo).
        final total = _totalAmount;
        if (_installmentCount > 1 && total != null && !total.isZero) {
          final installments = scheduleInstallments(
            mode: InstallmentInputMode.total,
            amount: total,
            count: _installmentCount,
            firstCycle: r.cycle,
          );
          final first = installments.first.amount;
          final rest = installments.last.amount;
          final start = installments.first.cycle;
          final end = installments.last.cycle;
          lines.add(
              '$_installmentCount× de ${formatBrl(rest)} · total ${formatBrl(total)}');
          if (first != rest) {
            lines.add('1ª parcela ${formatBrl(first)} (ajuste de centavos)');
          }
          lines.add(
              'Começa em ${_cycleLabel(start)}, termina em ${_cycleLabel(end)}');
        }
      }
    }
    if (lines.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: t.glow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.info, size: 16, color: t.accent),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final line in lines)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(line,
                        style:
                            TextStyle(color: t.textPrimary, fontSize: 13)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
