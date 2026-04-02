import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_service.dart';
import '../domain/auth_state.dart';
import '../providers/auth_providers.dart';

class AuthViewModel extends Notifier<AuthState> {
  late final AuthService _authService;

  @override
  AuthState build() {
    _authService = ref.watch(authServiceProvider);
    return const AuthState.unauthenticated();
  }

  Future<void> login({
    required String cashierId,
    required String password,
  }) async {
    state = const AuthState.loading();
    state = await _authService.login(
      cashierId: cashierId,
      password: password,
    );
  }

  Future<void> logout() async {
    await _authService.logout();
    state = const AuthState.unauthenticated();
  }
}
