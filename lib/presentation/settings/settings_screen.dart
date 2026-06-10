import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/picker_field.dart';
import '../providers.dart';

/// Configurações: dia de pagamento (âncora do ciclo) e antecedência do
/// lembrete. Mudou -> notificationSyncProvider reagenda sozinho (ele watch'a
/// o settingsProvider).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;
    final repo = ref.read(repositoryProvider);

    if (settings == null) {
      return const AppScaffold(
          body: Center(child: CircularProgressIndicator()));
    }

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          PickerFormField<int>(
            key: ValueKey('payday_${settings.payday}'),
            label: 'Dia do pagamento',
            sheetTitle: 'Dia em que você recebe',
            prefixIcon: LucideIcons.calendarCheck,
            initialValue: settings.payday,
            options: [
              for (var d = 1; d <= 31; d++)
                PickerOption(value: d, label: 'Dia $d'),
            ],
            onChanged: (d) => repo.updateSettings(payday: d),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: AppSpacing.md, top: AppSpacing.xs),
            child: Text(
              'Âncora do ciclo: tudo que vence entre um pagamento e o próximo '
              'pertence ao mesmo ciclo.',
              style: TextStyle(color: t.textSecondary, fontSize: 12),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          PickerFormField<int>(
            key: ValueKey('remind_${settings.reminderDaysBefore}'),
            label: 'Lembrete antes do pagamento',
            sheetTitle: 'Quantos dias antes',
            prefixIcon: LucideIcons.bellRing,
            initialValue: settings.reminderDaysBefore,
            options: [
              for (var d = 1; d <= 15; d++)
                PickerOption(value: d, label: '$d ${d == 1 ? 'dia' : 'dias'} antes'),
            ],
            onChanged: (d) => repo.updateSettings(reminderDaysBefore: d),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: AppSpacing.md, top: AppSpacing.xs),
            child: Text(
              'Notificação com quanto cobrar de cada pessoa, antes de você '
              'pagar as faturas.',
              style: TextStyle(color: t.textSecondary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
