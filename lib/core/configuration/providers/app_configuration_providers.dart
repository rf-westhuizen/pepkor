import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../database/local_db.dart';
import '../app_config.dart';
import '../configuration_service.dart';

// configurationServiceProvider provides the dependency instance
// appConfigurationProvider manages the async loading state
// appConfigProvider exposes the resolved result

// Use Provider for plain dependencies/services
// Use FutureProvider/StreamProvider for async derived state
// Use Notifier/AsyncNotifier when the class itself owns mutable app state over time

final configurationServiceProvider = Provider<ConfigurationService>((ref) {
  final service = ConfigurationService(
    localDb: LocalDb.instance,
    httpClient: http.Client(),
  );

  ref.onDispose(service.dispose);
  return service;
});

// This is the real bootstrap loader, using a FutureProvider that gives me an AsyncValue<AppConfig>
final appConfigurationProvider = FutureProvider<AppConfig>((ref) async {
  final service = ref.watch(configurationServiceProvider);
  return service.load();
});

// Basic provider: ready to use ApiConfig variables from the app
final appConfigProvider = Provider<AppConfig>((ref) {
  return ref.watch(appConfigurationProvider).requireValue;
});
