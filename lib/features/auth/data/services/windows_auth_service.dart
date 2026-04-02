import '../../domain/auth_service.dart';
import '../../domain/auth_state.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_exception.dart';

/// Authenticates against the remote Windows API.
class WindowsAuthService implements AuthService {
  WindowsAuthService(this._apiClient);

  final ApiClient _apiClient;
  AuthState _currentState = const AuthState.initial();

  @override
  AuthState get currentState => _currentState;

  @override
  Future<AuthState> login({
    required String cashierId,
    required String password,
  }) async {
    try {
      _currentState = const AuthState.loading();

      final response = await _apiClient.post(
        '/auth/login',
        body: {'cashierId': cashierId, 'password': password},
      );

      _currentState = AuthState.authenticated(
        cashierId: cashierId,
        cashierName: response['cashierName'] as String? ?? cashierId,
      );
      return _currentState;
    } on ApiException catch (e) {
      _currentState = AuthState.error(e.message);
      return _currentState;
    } catch (e) {
      _currentState = AuthState.error('Unexpected error: $e');
      return _currentState;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout', body: {});
    } catch (_) {}
    _currentState = const AuthState.unauthenticated();
  }
}
