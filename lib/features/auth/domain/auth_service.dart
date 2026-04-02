import 'auth_state.dart';

/// Contract for authentication.
abstract class AuthService {
  Future<AuthState> login({
    required String cashierId,
    required String password,
  });

  Future<void> logout();

  AuthState get currentState;
}
