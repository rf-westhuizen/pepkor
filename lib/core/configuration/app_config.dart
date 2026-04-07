enum BackendMode {
  offline,
  online,
}

// All the variables needed at startup: before the login_screen is shown
class AppConfig {
  const AppConfig({
    required this.backendMode,
    required this.apiBaseUrl,
    required this.listenerHost,
    required this.listenerPort,
    required this.storeId,
    required this.activeCashierCount,
    required this.listenerReachable,
    this.apiKey,
  });

  final BackendMode backendMode;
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
