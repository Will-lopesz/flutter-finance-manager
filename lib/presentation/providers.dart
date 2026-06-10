import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';
import '../data/drift_repository.dart';
import '../domain/repository.dart';

/// Providers Riverpod = a "injeção de dependência" reativa da app.
/// (RN: equivale aos seus Contexts/stores — mas tipados e com auto-dispose.)

/// O banco vive enquanto a app vive.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// A UI consome a interface, não a impl concreta.
final repositoryProvider = Provider<Repository>(
  (ref) => DriftRepository(ref.watch(databaseProvider)),
);

/// Settings reativo (stream da linha única).
final settingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(repositoryProvider).watchSettings(),
);
