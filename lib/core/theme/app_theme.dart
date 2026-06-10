import 'package:flutter/material.dart';
import 'tokens.dart';

/// Transição de página por fade (300ms, easeOut) — combina com as entradas
/// suaves do design system. Custo: no iOS perde o gesto de swipe-back da
/// transição Cupertino padrão (voltar fica só pelo botão).
class FadePageTransitionsBuilder extends PageTransitionsBuilder {
  const FadePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurveTween(curve: Curves.easeOut).animate(animation),
      child: child,
    );
  }
}

/// Monta o `ThemeData` dark a partir dos tokens. Poppins é o font family
/// padrão (empacotada como asset — offline). Toda a UI lê cores via
/// `AppTokens`, então trocar pra light depois = adicionar `AppTokens.light`.
ThemeData buildDarkTheme() {
  const t = AppTokens.dark;
  final base = ThemeData.dark(useMaterial3: true);

  return base.copyWith(
    scaffoldBackgroundColor: t.surface,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: FadePageTransitionsBuilder(),
        TargetPlatform.android: FadePageTransitionsBuilder(),
      },
    ),
    colorScheme: base.colorScheme.copyWith(
      surface: t.surface,
      primary: t.accent,
      secondary: t.accentSecondary,
      error: t.negative,
    ),
    textTheme: base.textTheme.apply(
      fontFamily: 'Poppins',
      bodyColor: t.textPrimary,
      displayColor: t.textPrimary,
    ),
    extensions: const [t],
  );
}
