import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/configuration/providers/app_configuration_providers.dart';
import '../../../core/database/local_db.dart';
import '../../../core/network/api_client.dart';
import '../data/daos/cashiers_dao.dart';
import '../data/services/local_auth_service.dart';
import '../data/services/windows_auth_service.dart';
import '../domain/auth_service.dart';
import '../domain/auth_state.dart';
import '../presentation/auth_view_model.dart';

// TODO: This boolean should be updated as one of the appConfig variables
const bool useWindowsApi = false;

final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  final client = ApiClient(baseUrl: config.apiBaseUrl);
  ref.onDispose(client.dispose);
  return client;
});

final localDbProvider = Provider<LocalDb>((ref) {
  return LocalDb.instance;
});

final cashiersDaoProvider = Provider<CashiersDao>((ref) {
  return CashiersDao(ref.watch(localDbProvider));
});


// TODO: This is the magic where we swap between local 'offline' or remote 'online'
final authServiceProvider = Provider<AuthService>((ref) {
  if (useWindowsApi) {
    return WindowsAuthService(ref.watch(apiClientProvider));
  }
  return LocalAuthService(ref.watch(cashiersDaoProvider));
});

final authViewModelProvider =
    NotifierProvider<AuthViewModel, AuthState>(AuthViewModel.new);
