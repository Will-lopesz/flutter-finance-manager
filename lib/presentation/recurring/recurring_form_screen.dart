import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/cycle.dart';
import '../../core/format.dart';
import '../../core/money.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/picker_field.dart';
import '../../domain/models/recurring_template.dart';
import '../../domain/models/transaction.dart' as domain;
import '../cards/cards_providers.dart';
import '../providers.dart';
import '../registry/registry_providers.dart';

enum _Duration { forever, fixed }

/// Form de recorrente: aluguel/assinatura (pra sempre) ou financiamento
/// (N vezes -> endCycle calculado e para sozinho).
class RecurringFormScreen extends ConsumerStatefulWidget {
  final RecurringTemplate? template;
  const RecurringFormScreen({super.key, this.template});

  @override
  ConsumerState<RecurringFormScreen> createState() =>
      _RecurringFormScreenState();
}

class _RecurringFormScreenState extends ConsumerState<RecurringFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionController;
  late final TextEditingController _amountController;
  late domain.SourceType _sourceType;
  int? _sourceId;
  int? _categoryId;
  int? _personId;
  late int _dueDay;
  late _Duration _duration;
  late int _timesCount;
  YearMonth? _startCycle;
  late bool _isSavings;
  late bool _savingsCountsToGoal;

  @override
  void initState() {
    super.initState();
    final t = widget.template;
    _descriptionController = TextEditingController(text: t?.description ?? '');
    _amountController = TextEditingController(
        text: t == null ? '' : formatAmount(t.defaultAmount));
    _sourceType = t?.sourceType ?? domain.SourceType.account;
    _sourceId = t?.sourceId;
    _categoryId = t?.categoryId;
    _personId = t?.personId;
    _dueDay = t?.dueDay ?? 10;
    _isSavings = t?.isSavings ?? false;
    _savingsCountsToGoal = t?.savingsCountsToGoal ?? true;
    _startCycle = t?.startCycle;
    if (t?.endCycle != null) {
      _duration = _Duration.fixed;
      // reconstrói o nº de vezes a partir do intervalo start..end
      _timesCount = (t!.endCycle!.year * 12 + t.endCycle!.month) -
          (t.startCycle.year * 12 + t.startCycle.month) +
          1;
    } else {
      _duration = _Duration.forever;
      _timesCount = 12;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_sourceId == null || _categoryId == null || _personId == null) return;
    final start = _startCycle!;
    final end = _duration == _Duration.fixed
        ? start.plusMonths(_timesCount - 1)
        : null;

    await ref.read(repositoryProvider).upsertRecurringTemplate(
          id: widget.template?.id,
          description: _descriptionController.text.trim(),
          categoryId: _categoryId!,
          sourceType: _sourceType,
          sourceId: _sourceId!,
          defaultAmount: tryParseBrl(_amountController.text)!,
          dueDay: _dueDay,
          personId: _personId!,
          startCycle: start,
          endCycle: end,
          isSavings: _isSavings,
          savingsCountsToGoal: _savingsCountsToGoal,
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final cards = ref.watch(cardsProvider).value ?? [];
    final accounts = ref.watch(accountsProvider).value ?? [];
    final categories = ref.watch(categoriesProvider).value ?? [];
    final persons = ref.watch(personsProvider).value ?? [];
    final settings = ref.watch(settingsProvider).value;

    if (_personId == null && persons.isNotEmpty) {
      _personId = persons.firstWhere((p) => p.isSelf).id;
    }
    // ciclo inicial default = ciclo atual (mês-calendário)
    final current = settings == null ? null : currentCycle(DateTime.now());
    if (current != null) _startCycle ??= current;

    return AppScaffold(
      appBar: AppBar(
        title: Text(widget.template == null
            ? 'Nova recorrente'
            : 'Editar recorrente'),
        backgroundColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TextFormField(
              controller: _descriptionController,
              autofocus: widget.template == null,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                hintText: 'ex: Aluguel, Energia, Financiamento BV',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Informe a descrição' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              inputFormatters: [BrlInputFormatter()],
              decoration: const InputDecoration(
                labelText: 'Valor',
                prefixText: 'R\$ ',
                hintText: '0,00',
                helperText: 'Dá pra ajustar o valor de um ciclo específico depois',
              ),
              validator: (v) {
                final parsed = tryParseBrl(v ?? '');
                if (parsed == null || parsed.isZero) return 'Informe o valor';
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            SegmentedButton<domain.SourceType>(
              segments: const [
                ButtonSegment(
                    value: domain.SourceType.account,
                    icon: Icon(LucideIcons.landmark, size: 16),
                    label: Text('Conta')),
                ButtonSegment(
                    value: domain.SourceType.card,
                    icon: Icon(LucideIcons.creditCard, size: 16),
                    label: Text('Cartão')),
              ],
              selected: {_sourceType},
              onSelectionChanged: (s) => setState(() {
                _sourceType = s.first;
                _sourceId = null;
              }),
            ),
            const SizedBox(height: AppSpacing.md),
            PickerFormField<int>(
              key: ValueKey(_sourceType),
              label:
                  _sourceType == domain.SourceType.card ? 'Cartão' : 'Conta',
              sheetTitle: 'Escolher origem',
              prefixIcon: _sourceType == domain.SourceType.card
                  ? LucideIcons.creditCard
                  : LucideIcons.landmark,
              initialValue: _sourceId,
              options: [
                if (_sourceType == domain.SourceType.card)
                  for (final c in cards)
                    PickerOption(value: c.id, label: c.name)
                else
                  for (final a in accounts)
                    PickerOption(value: a.id, label: a.name),
              ],
              onChanged: (v) => setState(() => _sourceId = v),
              validator: (v) => v == null ? 'Escolha a origem' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            PickerFormField<int>(
              label: 'Categoria',
              sheetTitle: 'Escolher categoria',
              prefixIcon: LucideIcons.tag,
              initialValue: _categoryId,
              options: [
                for (final c in categories)
                  PickerOption(value: c.id, label: c.name),
              ],
              onChanged: (v) => setState(() => _categoryId = v),
              validator: (v) => v == null ? 'Escolha a categoria' : null,
            ),
            const SizedBox(height: AppSpacing.md),
            PickerFormField<int>(
              key: ValueKey('dueday_$_sourceType'),
              label: _sourceType == domain.SourceType.card
                  ? 'Dia da cobrança no cartão'
                  : 'Dia de vencimento',
              sheetTitle: _sourceType == domain.SourceType.card
                  ? 'Dia em que cobra no cartão'
                  : 'Dia de vencimento',
              prefixIcon: LucideIcons.calendar,
              initialValue: _dueDay,
              options: [
                for (var d = 1; d <= 31; d++)
                  PickerOption(value: d, label: 'Dia $d'),
              ],
              onChanged: (v) => setState(() => _dueDay = v),
            ),
            if (_sourceType == domain.SourceType.card)
              Padding(
                padding: const EdgeInsets.only(
                    left: AppSpacing.md, top: AppSpacing.xs),
                child: Text(
                  'Entra na fatura do cartão no ciclo certo (ex: Spotify '
                  'cobra dia 9 → fatura que fecha depois do dia 9).',
                  style: TextStyle(color: t.textSecondary, fontSize: 12),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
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
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            SegmentedButton<_Duration>(
              segments: const [
                ButtonSegment(
                    value: _Duration.forever,
                    icon: Icon(LucideIcons.infinity, size: 16),
                    label: Text('Pra sempre')),
                ButtonSegment(
                    value: _Duration.fixed,
                    icon: Icon(LucideIcons.hash, size: 16),
                    label: Text('N vezes')),
              ],
              selected: {_duration},
              onSelectionChanged: (s) => setState(() => _duration = s.first),
            ),
            if (_duration == _Duration.fixed) ...[
              const SizedBox(height: AppSpacing.md),
              PickerFormField<int>(
                key: ValueKey('times_$_timesCount'),
                label: 'Quantas vezes',
                sheetTitle: 'Número de vezes',
                prefixIcon: LucideIcons.hash,
                initialValue: _timesCount,
                options: [
                  for (var n = 2; n <= 72; n++)
                    PickerOption(value: n, label: '${n}x'),
                ],
                onChanged: (v) => setState(() => _timesCount = v),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            if (current != null)
              PickerFormField<YearMonth>(
                label: 'Começa no ciclo',
                sheetTitle: 'Primeiro ciclo',
                prefixIcon: LucideIcons.calendarRange,
                initialValue: _startCycle,
                options: [
                  for (var i = -12; i <= 24; i++)
                    PickerOption(
                      value: current.plusMonths(i),
                      label: cycleTitle(current.plusMonths(i)),
                    ),
                ],
                onChanged: (v) => setState(() => _startCycle = v),
              ),
            if (_duration == _Duration.fixed && _startCycle != null)
              Padding(
                padding: const EdgeInsets.only(
                    left: AppSpacing.md, top: AppSpacing.xs),
                child: Text(
                  'Termina em ${cycleLabel(_startCycle!.plusMonths(_timesCount - 1))}',
                  style: TextStyle(color: t.textSecondary, fontSize: 12),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            SwitchListTile(
              value: _isSavings,
              onChanged: (v) => setState(() => _isSavings = v),
              title: const Text('É poupança'),
              subtitle: Text('Abate do "posso gastar" como aporte',
                  style: TextStyle(color: t.textSecondary, fontSize: 12)),
              activeTrackColor: t.accent,
              contentPadding: EdgeInsets.zero,
            ),
            if (_isSavings)
              SwitchListTile(
                value: _savingsCountsToGoal,
                onChanged: (v) => setState(() => _savingsCountsToGoal = v),
                title: const Text('Conta pra meta de patrimônio'),
                subtitle: Text('Soma no pote (6×/93×). Desligue se a reserva é '
                    'pra outro motivo.',
                    style: TextStyle(color: t.textSecondary, fontSize: 12)),
                activeTrackColor: t.accent,
                contentPadding: EdgeInsets.zero,
              ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(LucideIcons.check),
              label: Text(widget.template == null ? 'Adicionar' : 'Salvar'),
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
}
