import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../providers.dart';
import 'registry_providers.dart';
import 'simple_registry_screen.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repositoryProvider);
    return SimpleRegistryScreen(
      title: 'Categorias',
      icon: LucideIcons.tag,
      addHint: 'ex: Mercado, Farmácia',
      items: ref.watch(categoriesProvider).whenData(
          (list) => [for (final c in list) (id: c.id, name: c.name)]),
      onSave: (id, name) => repo.upsertCategory(id: id, name: name),
      onDelete: repo.deleteCategory,
    );
  }
}
