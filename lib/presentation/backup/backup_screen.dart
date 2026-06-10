import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/theme/tokens.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../data/backup_service.dart';
import '../providers.dart';

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(databaseProvider)),
);

class BackupScreen extends ConsumerWidget {
  const BackupScreen({super.key});

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final json = await ref.read(backupServiceProvider).exportJson();
      final dir = await getTemporaryDirectory();
      final now = DateTime.now();
      final stamp =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      final file = File('${dir.path}/meu-bolso-backup-$stamp.json');
      await file.writeAsString(json);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: 'Backup Meu Bolso'),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Falha ao exportar: $e')));
    }
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);

    // withData: true garante os bytes mesmo quando o iOS não dá um path local
    // (arquivos do iCloud/Arquivos costumam vir sem path -> seleção silenciosa).
    final FilePickerResult? result;
    try {
      result = await FilePicker.pickFiles(withData: true);
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Não foi possível abrir o seletor: $e')),
      );
      return;
    }
    if (result == null || result.files.isEmpty) return; // usuário cancelou
    final picked = result.files.single;

    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Substituir todos os dados?'),
        content: const Text(
          'Importar apaga TUDO que está no app e restaura o backup. '
          'Essa ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Substituir'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      // Lê dos bytes (caminho confiável no iOS); cai pro path se necessário.
      final String json;
      if (picked.bytes != null) {
        json = utf8.decode(picked.bytes!);
      } else if (picked.path != null) {
        json = await File(picked.path!).readAsString();
      } else {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Não foi possível ler o arquivo selecionado'),
          ),
        );
        return;
      }
      await ref.read(backupServiceProvider).importJson(json);
      messenger.showSnackBar(
        const SnackBar(content: Text('Backup restaurado ✓')),
      );
    } on FormatException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Falha ao importar: $e')));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).extension<AppTokens>()!;

    return AppScaffold(
      appBar: AppBar(
        title: const Text('Backup'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(
            'Enquanto não há nuvem, proteja seus dados exportando um arquivo '
            'JSON de vez em quando (iCloud, email, Arquivos).',
            style: TextStyle(color: t.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: () => _export(context, ref),
            icon: const Icon(LucideIcons.upload, size: 18),
            label: const Text('Exportar backup'),
            style: FilledButton.styleFrom(
              backgroundColor: t.accent,
              foregroundColor: t.surface,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: () => _import(context, ref),
            icon: const Icon(LucideIcons.download, size: 18),
            label: const Text('Importar (substitui tudo)'),
            style: OutlinedButton.styleFrom(
              foregroundColor: t.negative,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
