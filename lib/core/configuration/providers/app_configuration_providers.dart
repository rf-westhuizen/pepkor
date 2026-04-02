import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../database/local_db.dart';
import '../app_config.dart';
import '../configuration_service.dart';

final configurationServiceProvider = Provider<ConfigurationService>((ref) {
  final service = ConfigurationService(
    localDb: LocalDb.instance,
    httpClient: http.Client(),
  );

  ref.onDispose(service.dispose);
  return service;
});

final appConfigurationProvider = FutureProvider<AppConfig>((ref) async {
  final service = ref.watch(configurationServiceProvider);
  return service.load();
});

final appConfigProvider = Provider<AppConfig>((ref) {
  return ref.watch(appConfigurationProvider).requireValue;
});
