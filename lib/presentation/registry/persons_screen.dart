import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../domain/models/person.dart';
import '../providers.dart';
import 'registry_providers.dart';

/// Pessoas: CRUD + badge "Eu" + ação "tornar Eu" (transfere isSelf).
/// A pessoa isSelf não pode ser excluída (invariante do domínio).
class PersonsScreen extends ConsumerWidget {
  const PersonsScreen({super.key});

  Future<void> _openForm(BuildContext context, WidgetRef ref,
      {Person? person}) async {
    final controller = TextEditingController(text: person?.name ?? '');
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(person == null ? 'Nova pessoa' : 'Renomear'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'ex: Maria, João'),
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
      await ref
          .read(repositoryProvider)
          .upsertPerson(id: person?.id, name: name);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;
    final persons = ref.watch(personsProvider);

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Pessoas'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context, ref),
        backgroundColor: t.accent,
        foregroundColor: t.surface,
        child: const Icon(LucideIcons.plus),
      ),
      body: persons.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Erro: $e', style: TextStyle(color: t.negative)),
        ),
        data: (list) => ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.md),
          itemCount: list.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, i) {
            final person = list[i];
            return Material(
              color: t.surfaceAlt,
              borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
              child: InkWell(
                onTap: () => _openForm(context, ref, person: person),
                borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  child: Row(
                    children: [
                      Icon(
                        person.isSelf
                            ? LucideIcons.userCheck
                            : LucideIcons.user,
                        color: person.isSelf ? t.accent : t.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: Text(person.name)),
                      if (person.isSelf)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm, vertical: 2),
                          decoration: BoxDecoration(
                            color: t.glow,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusPill),
                          ),
                          child: Text('Eu',
                              style:
                                  TextStyle(color: t.accent, fontSize: 12)),
                        )
                      else
                        PopupMenuButton<String>(
                          icon: Icon(LucideIcons.ellipsisVertical,
                              size: 18, color: t.textSecondary),
                          onSelected: (action) async {
                            final repo = ref.read(repositoryProvider);
                            if (action == 'self') {
                              await repo.setSelfPerson(person.id);
                            } else if (action == 'delete') {
                              await repo.deletePerson(person.id);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                                value: 'self', child: Text('Tornar "Eu"')),
                            PopupMenuItem(
                                value: 'delete', child: Text('Excluir')),
                          ],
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
