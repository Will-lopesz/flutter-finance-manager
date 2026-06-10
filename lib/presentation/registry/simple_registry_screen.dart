import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';

/// Item genérico de cadastro nome-só (conta, categoria).
typedef RegistryItem = ({int id, String name});

/// Tela CRUD genérica pra cadastros que são só `nome` (contas, categorias).
/// Edição via diálogo — mais leve que tela cheia pra um campo único.
class SimpleRegistryScreen extends ConsumerWidget {
  final String title;
  final IconData icon;
  final String addHint;
  final AsyncValue<List<RegistryItem>> items;
  final Future<void> Function(int? id, String name) onSave;
  final Future<void> Function(int id) onDelete;

  const SimpleRegistryScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.addHint,
    required this.items,
    required this.onSave,
    required this.onDelete,
  });

  Future<void> _openForm(BuildContext context, {RegistryItem? item}) async {
    final controller = TextEditingController(text: item?.name ?? '');
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(item == null ? 'Novo' : 'Renomear'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(hintText: addHint),
          onSubmitted: (v) => Navigator.of(ctx).pop(v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    final name = saved?.trim();
    if (name != null && name.isNotEmpty) {
      await onSave(item?.id, name);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;

    return AppScaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: items.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Erro: $e', style: TextStyle(color: t.negative)),
        ),
        data: (list) => list.isEmpty
            ? Center(
                child: Text('Nada aqui ainda — toque em +',
                    style: TextStyle(color: t.textSecondary)),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: list.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final item = list[i];
                  return Material(
                    color: t.surfaceAlt,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                    child: InkWell(
                      onTap: () => _openForm(context, item: item),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusCard),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          children: [
                            Icon(icon, color: t.accent, size: 20),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(child: Text(item.name)),
                            IconButton(
                              icon: Icon(LucideIcons.trash2,
                                  size: 18, color: t.textSecondary),
                              onPressed: () => onDelete(item.id),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 250.ms, delay: (40 * i).ms)
                      .slideY(begin: 0.08, curve: Curves.easeOut);
                },
              ),
      ),
    );
  }
}
