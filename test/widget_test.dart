import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:manager/core/money.dart';
import 'package:manager/presentation/app.dart';
import 'package:manager/presentation/providers.dart';

import 'fakes/fake_repository.dart';

void main() {
  testWidgets('App abre no dashboard com "Posso gastar"', (tester) async {
    // FakeRepository: streams síncronos, sem Drift -> sem timer pendente.
    final repo = FakeRepository(income: const Money(520000));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [repositoryProvider.overrideWithValue(repo)],
        child: const MeuBolsoApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Meu Bolso'), findsOneWidget);
    expect(find.text('Posso gastar'), findsOneWidget);
    // formatBrl usa NBSP após o R$ (intl pt_BR) -> compara via a função.
    // Aparece 2x: herói (spendable) e mini-stat renda (sem gastos são iguais).
    expect(find.text(formatBrl(const Money(520000))), findsNWidgets(2));
  });
}
