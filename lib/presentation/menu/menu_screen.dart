import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../backup/backup_screen.dart';
import '../cards/cards_screen.dart';
import '../goals/goals_screen.dart';
import '../overdue/overdue_screen.dart';
import '../providers.dart';
import '../recurring/income_screen.dart';
import '../recurring/recurring_screen.dart';
import '../registry/accounts_screen.dart';
import '../registry/categories_screen.dart';
import '../registry/persons_screen.dart';
import '../settings/settings_screen.dart';
import '../transactions/transactions_screen.dart';

/// Menu padrão: AppBar com voltar + lista de destinos. Substitui o hub
/// provisório (que não tinha como fechar).
class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final settings = ref.watch(settingsProvider).value;

    void push(Widget screen) {
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => screen));
    }

    final sections = <(String, List<(IconData, String, Widget)>)>[
      (
        'Movimentação',
        [
          (LucideIcons.receipt, 'Lançamentos', const TransactionsScreen()),
          (LucideIcons.repeat, 'Recorrentes', const RecurringScreen()),
          (LucideIcons.clockAlert, 'Vencidos', const OverdueScreen()),
        ]
      ),
      (
        'Cadastros',
        [
          (LucideIcons.creditCard, 'Cartões', const CardsScreen()),
          (LucideIcons.landmark, 'Contas', const AccountsScreen()),
          (LucideIcons.tag, 'Categorias', const CategoriesScreen()),
          (LucideIcons.users, 'Pessoas', const PersonsScreen()),
          (LucideIcons.wallet, 'Renda', const IncomeScreen()),
          (LucideIcons.target, 'Metas', const GoalsScreen()),
        ]
      ),
      (
        'Sistema',
        [
          (LucideIcons.settings, 'Configurações', const SettingsScreen()),
          (LucideIcons.hardDriveDownload, 'Backup', const BackupScreen()),
        ]
      ),
    ];

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          if (settings != null)
            Padding(
              padding: const EdgeInsets.only(
                  left: AppSpacing.sm, bottom: AppSpacing.md),
              child: Text(
                'Ciclo ancorado no dia ${settings.payday}',
                style: TextStyle(color: t.textSecondary, fontSize: 13),
              ),
            ),
          for (final (header, items) in sections) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.sm, AppSpacing.md, 0, AppSpacing.sm),
              child: Text(header,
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
                  for (final (icon, label, screen) in items)
                    ListTile(
                      leading: Icon(icon, size: 20, color: t.accent),
                      title: Text(label),
                      trailing: Icon(LucideIcons.chevronRight,
                          size: 16, color: t.textSecondary),
                      onTap: () => push(screen),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
