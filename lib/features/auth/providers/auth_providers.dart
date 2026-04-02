import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/configuration/app_config.dart';
import '../../../core/configuration/providers/app_configuration_providers.dart';
import '../../../core/database/local_db.dart';
import '../../../core/network/http_api_client.dart';
import '../data/daos/cashiers_dao.dart';
import '../data/services/offline_auth_service.dart';
import '../data/services/online_auth_service.dart';
import '../domain/auth_service.dart';
import '../domain/auth_state.dart';
import '../presentation/auth_view_model.dart';

final apiClientProvider = Provider<HttpApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  final client = HttpApiClient(baseUrl: config.apiBaseUrl);
  ref.onDispose(client.dispose);
  return client;
});

final localDbProvider = Provider<LocalDb>((ref) {
  return LocalDb.instance;
});

final cashiersDaoProvider = Provider<CashiersDao>((ref) {
  return CashiersDao(ref.watch(localDbProvider));
});

/// App-wide backend mode comes from bootstrap configuration.
///
/// - [BackendMode.offline] -> OfflineAuthService (SQLite)
/// - [BackendMode.online] -> OnlineAuthService (HTTP)
final authServiceProvider = Provider<AuthService>((ref) {
  final backendMode = ref.watch(appConfigProvider).backendMode;

  switch (backendMode) {
    case BackendMode.online:
      return OnlineAuthService(ref.watch(apiClientProvider));
    case BackendMode.offline:
      return OfflineAuthService(ref.watch(cashiersDaoProvider));
  }
});

final authViewModelProvider =
    NotifierProvider<AuthViewModel, AuthState>(AuthViewModel.new);
