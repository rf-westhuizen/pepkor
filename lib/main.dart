import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/configuration/presentation/app_bootstrap_gate.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: PepkorApp()));
}

class PepkorApp extends StatelessWidget {
  const PepkorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pepkor POS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppBootstrapGate(),
    );
  }
}
