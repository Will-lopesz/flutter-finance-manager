import 'package:flutter/material.dart';
import '../theme/tokens.dart';

/// Scaffold padrão da app: fundo `surface` com **orbs de gradiente sutis**
/// (espelhando os blobs do dashboard do portfólio). Conteúdo entra por cima.
class AppScaffold extends StatelessWidget {
  final Widget body;
  final Widget? floatingActionButton;
  final PreferredSizeWidget? appBar;

  const AppScaffold({
    super.key,
    required this.body,
    this.floatingActionButton,
    this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).extension<AppTokens>()!;
    return Scaffold(
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      body: Stack(
        children: [
          // orbs de fundo
          Positioned(
            top: -80,
            right: -60,
            child: _Orb(color: t.accent.withValues(alpha: 0.18), size: 260),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: _Orb(color: t.accentSecondary.withValues(alpha: 0.14), size: 300),
          ),
          SafeArea(child: body),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  final Color color;
  final double size;
  const _Orb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
}
