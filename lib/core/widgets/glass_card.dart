import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/tokens.dart';

/// Glassmorphism adaptado: blur + borda translúcida + glow.
/// Usar SÓ nos elementos-herói (card "Posso gastar", FAB, header do mês).
/// Listas/itens usam superfície sólida (legibilidade + performance).
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool glow;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.glow = true,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: t.surfaceAlt.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            boxShadow: glow
                ? [BoxShadow(color: t.glow, blurRadius: 32, spreadRadius: -4)]
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
