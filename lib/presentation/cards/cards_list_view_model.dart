import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/credit_card.dart';
import '../providers.dart';

/// ViewModel da LISTA de cartões (MVVM).
///
/// Junta numa classe só o que antes estava espalhado: o **estado reativo**
/// (a lista que o Drift emite) e os **comandos** da tela (`delete`). A View
/// não conhece mais o Repository — só conversa com este ViewModel.
///
/// (RN: pense num hook/store que expõe `data` + ações como `remove(id)`.
/// `StreamNotifier.build` = o `useEffect` que assina o stream e devolve o
/// estado já embrulhado em loading/erro/data — o `AsyncValue`.)
class CardsListViewModel extends StreamNotifier<List<CreditCard>> {
  @override
  Stream<List<CreditCard>> build() =>
      ref.watch(repositoryProvider).watchCards();

  /// Comando: exclui um cartão. A confirmação (diálogo) é da View; a regra
  /// de persistência vive aqui.
  Future<void> delete(int id) =>
      ref.read(repositoryProvider).deleteCard(id);
}

/// O provider expõe o ViewModel. `.notifier` dá acesso aos comandos;
/// observar o provider direto dá o `AsyncValue<List<CreditCard>>`.
final cardsListViewModelProvider =
    StreamNotifierProvider<CardsListViewModel, List<CreditCard>>(
  CardsListViewModel.new,
);
