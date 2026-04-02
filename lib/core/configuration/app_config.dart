class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
    required this.listenerHost,
    required this.listenerPort,
    required this.storeId,
    required this.activeCashierCount,
    required this.listenerReachable,
    this.apiKey,
  });

  final String apiBaseUrl;
  final String listenerHost;
  final int listenerPort;
  final String storeId;
  final int activeCashierCount;
  final bool listenerReachable;
  final String? apiKey;

  bool get isValid =>
      apiBaseUrl.isNotEmpty &&
      listenerHost.isNotEmpty &&
      listenerPort > 0 &&
      storeId.isNotEmpty &&
      activeCashierCount > 0;
}

