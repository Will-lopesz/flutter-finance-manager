import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import 'dashboard/dashboard_screen.dart';
import 'onboarding/onboarding_screen.dart';
import 'providers.dart';

class MeuBolsoApp extends ConsumerWidget {
  const MeuBolsoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value;

    return MaterialApp(
      title: 'Meu Bolso',
      debugShowCheckedModeBanner: false,
      theme: buildDarkTheme(),
      // Primeiro uso -> onboarding guiado; depois abre direto no dashboard
      // do ciclo atual (user story 1).
      home: settings == null
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : settings.onboardingDone
              ? const DashboardScreen()
              : const OnboardingScreen(),
    );
  }
}
