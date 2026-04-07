import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../database/local_db.dart';
import 'app_config.dart';

class ConfigurationException implements Exception {
  const ConfigurationException(this.message);

  final String message;

  @override
  String toString() => 'ConfigurationException: $message';
}

/// Loads app-wide runtime configuration before feature flows start.
///
/// Sources used in this example:
/// - Local DB (required): verifies we have active cashiers
/// - Environment variables (required/fallback values)
/// - Optional listener HTTP bootstrap call (best effort)
class ConfigurationService {
  ConfigurationService({
    required LocalDb localDb,
    http.Client? httpClient,
  })  : _localDb = localDb,
        _httpClient = httpClient ?? http.Client();

  final LocalDb _localDb;
  final http.Client _httpClient;

  static const _defaultApiBaseUrl = 'http://192.168.1.100:5000/api';
  static const _defaultStoreId = 'PEPKOR-STORE-01';

  Future<AppConfig> load() async {
    final activeCashierCount = await _readActiveCashierCount();
    if (activeCashierCount <= 0) {
      throw const ConfigurationException(
        'No active cashiers found in local database.',
      );
    }

    final env = Platform.environment;
    final listenerHost = env['PEPKOR_LISTENER_HOST'] ??
        (Platform.isWindows ? '127.0.0.1' : 'localhost');
    final listenerPort =
        int.tryParse(env['PEPKOR_LISTENER_PORT'] ?? '') ?? 6565;
    final apiBaseUrl = env['PEPKOR_API_BASE_URL'] ?? _defaultApiBaseUrl;
    final storeId = env['PEPKOR_STORE_ID'] ?? _defaultStoreId;
    final envApiKey = env['PEPKOR_API_KEY'];

    final remoteBootstrap =
        await _fetchRemoteBootstrap(host: listenerHost, port: listenerPort);
    final remoteApiBaseUrl = remoteBootstrap?['apiBaseUrl']?.toString();
    final remoteApiKey = remoteBootstrap?['apiKey']?.toString();
    final remoteStoreId = remoteBootstrap?['storeId']?.toString();

    final backendMode = _resolveBackendMode(
      envMode: env['PEPKOR_BACKEND_MODE'],
      remoteMode: remoteBootstrap?['backendMode']?.toString(),
    );

    final config = AppConfig(
      backendMode: backendMode,
      apiBaseUrl: remoteApiBaseUrl?.trim().isNotEmpty == true
          ? remoteApiBaseUrl!
          : apiBaseUrl,
      listenerHost: listenerHost,
      listenerPort: listenerPort,
      storeId: remoteStoreId?.trim().isNotEmpty == true
          ? remoteStoreId!
          : storeId,
      activeCashierCount: activeCashierCount,
      listenerReachable:
          await _isListenerReachable(host: listenerHost, port: listenerPort),
      apiKey: (remoteApiKey?.trim().isNotEmpty == true)
          ? remoteApiKey
          : envApiKey,
    );

    if (!config.isValid) {
      throw const ConfigurationException(
        'Missing required configuration values.',
      );
    }

    return config;
  }

  BackendMode _resolveBackendMode({
    required String? envMode,
    required String? remoteMode,
  }) {
    final raw = (envMode ?? remoteMode ?? 'offline').trim().toLowerCase();

    switch (raw) {
      case 'online':
      case 'windows':
      case 'windowsapi':
      case 'windows_api':
      case 'api':
      case 'remote':
        return BackendMode.online;
      case 'offline':
      case 'local':
      default:
        return BackendMode.offline;
    }
  }

  Future<int> _readActiveCashierCount() async {
    try {
      final row = await _localDb.customSelect(
        'SELECT COUNT(*) AS count FROM cashiers WHERE is_active = 1',
      ).getSingle();

      return row.read<int>('count');
    } catch (_) {
      throw const ConfigurationException(
        'Failed to read required cashier configuration from database.',
      );
    }
  }

  /// Optional endpoint to fetch runtime config from launcher/windows API.
  Future<Map<String, dynamic>?> _fetchRemoteBootstrap({
    required String host,
    required int port,
  }) async {
    final uri = Uri(
      scheme: 'http',
      host: host,
      port: port,
      path: 'bootstrap_config',
    );

    try {
      final response = await _httpClient
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 2));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
      }

      final body = response.body.trim();
      if (body.isEmpty) return null;
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } on TimeoutException {
      return null;
    } on SocketException {
      return null;
    } on FormatException {
      return null;
    } catch (_) {
      return null;
    }
  }

  // Test if the Windows API is running and responding
  Future<bool> _isListenerReachable({
    required String host,
    required int port,
  }) async {
    final uri = Uri(
      scheme: 'http',
      host: host,
      port: port,
      path: 'health',
    );

    try {
      final response = await _httpClient
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 2));
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (_) {
      return false;
    }
  }

  void dispose() => _httpClient.close();
}
