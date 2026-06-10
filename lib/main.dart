import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'presentation/app.dart';

void main() {
  // ProviderScope na raiz = onde vivem todos os providers Riverpod.
  runApp(const ProviderScope(child: MeuBolsoApp()));
}
