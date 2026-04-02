import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_providers.dart';
import 'login_screen.dart';
import '../../basket/presentation/basket_screen.dart';

/// Switches between [LoginScreen] and [BasketScreen] based on auth state.
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: authState.when(
        initial: () => const LoginScreen(),
        loading: () => const LoginScreen(),
        authenticated: (cashierId, cashierName) => BasketScreen(
          cashierId: cashierId,
          cashierName: cashierName,
        ),
        unauthenticated: (_) => const LoginScreen(),
        error: (_) => const LoginScreen(),
      ),
    );
  }
}
