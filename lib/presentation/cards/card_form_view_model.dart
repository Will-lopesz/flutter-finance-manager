import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Estado async do form de cartão: está salvando? deu erro de persistência?
/// (A validação de campo continua no `Form`/`validator` da View — `Form` é
/// API da camada View. Este estado é o que o VM controla.)
class CardFormStatus {
  final bool saving;
  final String? error;

  const CardFormStatus({this.saving = false, this.error});

  CardFormStatus copyWith({bool? saving, String? error, bool clearError = false}) =>
      CardFormStatus(
        saving: saving ?? this.saving,
        error: clearError ? null : (error ?? this.error),
      );
}

/// ViewModel do FORM de cartão (MVVM).
///
/// Dono do **comando `submit`** (a regra que antes estava no `_save()` da View)
/// e do **estado async** (`saving`/`error`). A View só dispara `submit(...)` e
/// reage ao status — não toca no Repository nem decide como persistir.
class CardFormViewModel extends Notifier<CardFormStatus> {
  @override
  CardFormStatus build() => const CardFormStatus();

  /// Persiste o cartão (insere se `id == null`, senão atualiza).
  /// Retorna `true` em sucesso — a View usa isso pra fechar a tela.
  Future<bool> submit({
    int? id,
    required String name,
    required int closingDay,
    required int dueDay,
  }) async {
    state = const CardFormStatus(saving: true);
    try {
      await ref.read(repositoryProvider).upsertCard(
            id: id,
            name: name.trim(),
            closingDay: closingDay,
            dueDay: dueDay,
          );
      state = const CardFormStatus(saving: false);
      return true;
    } catch (e) {
      state = CardFormStatus(saving: false, error: 'Erro ao salvar: $e');
      return false;
    }
  }
}

/// `autoDispose`: zera `saving`/`error` quando o form fecha — abrir de novo
/// começa limpo.
final cardFormViewModelProvider =
    NotifierProvider.autoDispose<CardFormViewModel, CardFormStatus>(
  CardFormViewModel.new,
);
