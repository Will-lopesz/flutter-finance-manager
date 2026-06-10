import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../providers.dart';
import 'registry_providers.dart';
import 'simple_registry_screen.dart';

class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    return SimpleRegistryScreen(
      title: 'Contas',
      icon: LucideIcons.landmark,
      addHint: 'ex: Nu Conta, Inter',
      items: ref.watch(accountsProvider).whenData(
          (list) => [for (final a in list) (id: a.id, name: a.name)]),
      onSave: (id, name) => repo.upsertAccount(id: id, name: name),
      onDelete: repo.deleteAccount,
    );
  }
}
