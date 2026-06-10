import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/tokens.dart';

/// Opção de um seletor.
class PickerOption<T> {
  final T value;
  final String label;
  final IconData? icon;

  const PickerOption({required this.value, required this.label, this.icon});
}

/// Bottom sheet de seleção (estilo app de banco): sobe de baixo, lista com
/// check na opção atual. Retorna o valor escolhido ou null (fechou sem
/// escolher).
Future<T?> showOptionPicker<T>(
  BuildContext context, {
  required String title,
  required List<PickerOption<T>> options,
  T? selected,
}) {
  final t = Theme.of(context).extension<AppTokens>()!;
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: t.surfaceAlt,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
            child: Text(title,
                style: TextStyle(
                    color: t.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final option in options)
                  ListTile(
                    leading: option.icon != null
                        ? Icon(option.icon,
                            size: 20,
                            color: option.value == selected
                                ? t.accent
                                : t.textSecondary)
                        : null,
                    title: Text(option.label,
                        style: TextStyle(
                            color: option.value == selected
                                ? t.accent
                                : t.textPrimary)),
                    trailing: option.value == selected
                        ? Icon(LucideIcons.check, size: 18, color: t.accent)
                        : null,
                    onTap: () => Navigator.of(ctx).pop(option.value),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    ),
  );
}

/// Campo de formulário que abre o [showOptionPicker] — substitui o
/// DropdownButtonFormField com visual de campo + sheet de baixo.
class PickerFormField<T> extends FormField<T> {
  PickerFormField({
    super.key,
    required String label,
    required String sheetTitle,
    required List<PickerOption<T>> options,
    IconData? prefixIcon,
    super.initialValue,
    ValueChanged<T>? onChanged,
    super.validator,
  }) : super(
          builder: (state) {
            final selectedOption = options
                .where((o) => o.value == state.value)
                .cast<PickerOption<T>?>()
                .firstOrNull;
            return InkWell(
              onTap: () async {
                final picked = await showOptionPicker<T>(
                  state.context,
                  title: sheetTitle,
                  options: options,
                  selected: state.value,
                );
                if (picked != null) {
                  state.didChange(picked);
                  onChanged?.call(picked);
                }
              },
              borderRadius: BorderRadius.circular(AppSpacing.sm),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: label,
                  prefixIcon:
                      prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
                  suffixIcon: const Icon(LucideIcons.chevronDown, size: 18),
                  errorText: state.errorText,
                ),
                isEmpty: selectedOption == null,
                child: Text(selectedOption?.label ?? ''),
              ),
            );
          },
        );
}
