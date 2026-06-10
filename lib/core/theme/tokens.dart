import 'package:flutter/material.dart';

import '../../domain/goal_calculator.dart';

/// Design tokens do portfólio (Nuxt). Centralizados aqui como `ThemeExtension`
/// pra habilitar light theme no futuro sem refatorar — espelha os `--portfolio-*`
/// do CSS. (RN: equivale a um objeto de tema/StyleSheet central + Context.)
///
/// MVP é dark-only, mas nada de cor hardcoded nos widgets: sempre
/// `Theme.of(context).extension<AppTokens>()`.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  final Color surface; // fundo base
  final Color surfaceAlt; // cards/superfícies elevadas
  final Color textPrimary;
  final Color textSecondary;
  final Color accent; // sky-400
  final Color accentSecondary; // indigo (fim do gradiente)
  final Color glow; // halo dos elementos-herói
  final Color positive; // sobra / a receber
  final Color negative; // estouro
  final Color warning; // âmbar: perto do teto / meta no caminho

  const AppTokens({
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.accentSecondary,
    required this.glow,
    required this.positive,
    required this.negative,
    required this.warning,
  });

  /// Paleta dark do portfólio.
  static const dark = AppTokens(
    surface: Color(0xFF0B0F19),
    surfaceAlt: Color(0xFF111827),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    accent: Color(0xFF38BDF8),
    accentSecondary: Color(0xFF818CF8),
    glow: Color(0x4038BDF8), // rgba(56,189,248,0.25)
    positive: Color(0xFF34D399),
    negative: Color(0xFFF87171),
    warning: Color(0xFFFBBF24), // amber-400
  );

  /// Gradiente accent -> indigo usado nos números-herói e no FAB.
  LinearGradient get accentGradient => LinearGradient(
        colors: [accent, accentSecondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  @override
  AppTokens copyWith({
    Color? surface,
    Color? surfaceAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? accent,
    Color? accentSecondary,
    Color? glow,
    Color? positive,
    Color? negative,
    Color? warning,
  }) =>
      AppTokens(
        surface: surface ?? this.surface,
        surfaceAlt: surfaceAlt ?? this.surfaceAlt,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
        accent: accent ?? this.accent,
        accentSecondary: accentSecondary ?? this.accentSecondary,
        glow: glow ?? this.glow,
        positive: positive ?? this.positive,
        negative: negative ?? this.negative,
        warning: warning ?? this.warning,
      );

  @override
  AppTokens lerp(covariant AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      glow: Color.lerp(glow, other.glow, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

/// Mapeia a saúde de uma meta (regra de negócio) pra cor do tema (UI).
Color goalHealthColor(AppTokens t, GoalHealth h) => switch (h) {
      GoalHealth.good => t.positive,
      GoalHealth.warning => t.warning,
      GoalHealth.bad => t.negative,
    };

/// Espaçamentos e raios padrão (pills `rounded-full`, cantos arredondados).
class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;

  static const radiusCard = 20.0;
  static const radiusPill = 999.0;
}
