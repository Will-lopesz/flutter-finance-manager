import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/picker_field.dart';
import '../../domain/models/credit_card.dart';
import 'card_form_view_model.dart';

/// Form de cartão: cria (card == null) ou edita. Dias via dropdown 1–31 —
/// inválido é impossível por construção.
class CardFormScreen extends ConsumerStatefulWidget {
  final CreditCard? card;
  const CardFormScreen({super.key, this.card});

  @override
  ConsumerState<CardFormScreen> createState() => _CardFormScreenState();
}

class _CardFormScreenState extends ConsumerState<CardFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late int _closingDay;
  late int _dueDay;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.card?.name ?? '');
    _closingDay = widget.card?.closingDay ?? 16;
    _dueDay = widget.card?.dueDay ?? 16;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    // Dispara o comando no ViewModel; ele persiste e devolve sucesso/falha.
    // A View não conhece mais o Repository.
    final ok = await ref.read(cardFormViewModelProvider.notifier).submit(
          id: widget.card?.id,
          name: _nameController.text,
          closingDay: _closingDay,
          dueDay: _dueDay,
        );
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final isEditing = widget.card != null;

    // Reage ao estado async do ViewModel.
    final status = ref.watch(cardFormViewModelProvider);
    // Erro de persistência vira SnackBar (efeito colateral, fora do build).
    ref.listen(cardFormViewModelProvider, (prev, next) {
      if (next.error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!)),
        );
      }
    });

    return AppScaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar cartão' : 'Novo cartão'),
        backgroundColor: Colors.transparent,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: !isEditing,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nome',
                hintText: 'ex: Nu, PicPay, Inter',
                prefixIcon: Icon(LucideIcons.creditCard),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Informe o nome' : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            _DayDropdown(
              label: 'Dia de fechamento',
              helper: 'Compra depois desse dia cai na próxima fatura',
              value: _closingDay,
              onChanged: (d) => setState(() => _closingDay = d),
            ),
            const SizedBox(height: AppSpacing.lg),
            _DayDropdown(
              label: 'Dia de vencimento',
              helper: 'Define qual salário paga a fatura (ciclo)',
              value: _dueDay,
              onChanged: (d) => setState(() => _dueDay = d),
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton.icon(
              onPressed: status.saving ? null : _save,
              icon: status.saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(LucideIcons.check),
              label: Text(isEditing ? 'Salvar' : 'Adicionar'),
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

class _DayDropdown extends StatelessWidget {
  final String label;
  final String helper;
  final int value;
  final ValueChanged<int> onChanged;

  const _DayDropdown({
    required this.label,
    required this.helper,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PickerFormField<int>(
          label: label,
          sheetTitle: label,
          prefixIcon: LucideIcons.calendar,
          initialValue: value,
          options: [
            for (var d = 1; d <= 31; d++)
              PickerOption(value: d, label: 'Dia $d'),
          ],
          onChanged: onChanged,
        ),
        Padding(
          padding: const EdgeInsets.only(
              left: AppSpacing.md, top: AppSpacing.xs),
          child: Text(helper,
              style: TextStyle(color: t.textSecondary, fontSize: 12)),
        ),
      ],
    );
  }
}
