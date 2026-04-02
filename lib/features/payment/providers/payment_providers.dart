import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/configuration/providers/app_configuration_providers.dart';
import '../../../core/network/listener_api_client.dart';
import '../data/services/local_listener_service.dart';
import '../domain/listener_service.dart';
import '../domain/payment_state.dart';
import '../presentation/payment_view_model.dart';

final listenerApiClientProvider = Provider<ListenerApiClient>((ref) {
  final config = ref.watch(appConfigProvider);

  final client = ListenerApiClient(
    host: config.listenerHost,
    port: config.listenerPort,
    apiKeyProvider: () async => config.apiKey,
  );

  ref.onDispose(client.dispose);
  return client;
});

final listenerServiceProvider = Provider<ListenerService>((ref) {
  return LocalListenerService(ref.watch(listenerApiClientProvider));
});

final paymentViewModelProvider =
    NotifierProvider<PaymentViewModel, PaymentState>(PaymentViewModel.new);
