import '../../domain/auth_service.dart';
import '../../domain/auth_state.dart';
import '../daos/cashiers_dao.dart';

/// Authenticates against the offline SQLite cashiers table.
class OfflineAuthService implements AuthService {
  OfflineAuthService(this._cashiersDao);

  final CashiersDao _cashiersDao;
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

      final cashier = await _cashiersDao.findByCredentials(
        cashierId,
        password,
      );

      if (cashier == null) {
        _currentState = const AuthState.unauthenticated(
          reason: 'Invalid cashier ID or password.',
        );
        return _currentState;
      }

      _currentState = AuthState.authenticated(
        cashierId: cashier.cashierId,
        cashierName: cashier.cashierName,
      );
      return _currentState;
    } catch (e) {
      _currentState = AuthState.error('Offline auth error: $e');
      return _currentState;
    }
  }

  @override
  Future<void> logout() async {
    _currentState = const AuthState.unauthenticated();
  }
}
