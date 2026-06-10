import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/credit_card.dart';
import '../providers.dart';

/// Lista reativa de cartões: o Drift emite a cada insert/update/delete, a UI
/// reconstrói sozinha. (RN: um useEffect+listener manual — aqui é só watch.)
final cardsProvider = StreamProvider<List<CreditCard>>(
  (ref) => ref.watch(repositoryProvider).watchCards(),
);
