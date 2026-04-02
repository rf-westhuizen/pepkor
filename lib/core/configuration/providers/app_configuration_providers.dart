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


// why is there a class inside this provider file, is this class in the correct folder location, is this not the viewmodel for the view, should it not be under presentation and be call the same as the view
class AppConfigurationNotifier extends AsyncNotifier<AppConfig> {
  late final ConfigurationService _service;

  @override
  Future<AppConfig> build() async {
    _service = ref.watch(configurationServiceProvider);
    return _service.load();
  }

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_service.load);
  }
}

final appConfigurationProvider =
    AsyncNotifierProvider<AppConfigurationNotifier, AppConfig>(
  AppConfigurationNotifier.new,
);

final appConfigProvider = Provider<AppConfig>((ref) {
  return ref.watch(appConfigurationProvider).requireValue;
});
