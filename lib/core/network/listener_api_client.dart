import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ListenerApiException implements Exception {
  const ListenerApiException(
    this.message, {
    this.statusCode,
    this.data,
  });

  final String message;
  final int? statusCode;
  final dynamic data;

  @override
  String toString() => 'LauncherApiException($statusCode): $message';
}


/// TODO: why do we have api_client.dart and this listener_api_client.dart file, why nit pass in the host and ip when creating this instance of this class if it just handles HTTP calls?
/// TODO: Some HTTP calls will use the api/key and some will not

/// HTTP client for the local launcher server running on port 6565.
///
/// Keeps transport concerns in one place:
/// - URI creation
/// - API key header injection
/// - request timeout
/// - JSON encode/decode
/// - common error mapping
class ListenerApiClient {
  ListenerApiClient({
    required this.host,
    this.port = 6565,
    this.timeout = const Duration(seconds: 60),
    this.apiKeyProvider,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String host;
  final int port;
  final Duration timeout;
  final Future<String?> Function()? apiKeyProvider;
  final http.Client _client;

  Uri _uri(String endpoint, {Map<String, String>? queryParameters}) {
    return Uri(
      scheme: 'http',
      host: host,
      port: port,
      path: endpoint,
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, String>> _headers() async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    final key = await apiKeyProvider?.call();
    if (key != null && key.isNotEmpty) {
      headers['apiKey'] = key;
    }

    return headers;
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'GET',
      endpoint: endpoint,
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> post(
    String endpoint, {
    Object? body,
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'POST',
      endpoint: endpoint,
      body: body,
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> _request({
    required String method,
    required String endpoint,
    Object? body,
    Map<String, String>? queryParameters,
  }) async {
    final uri = _uri(endpoint, queryParameters: queryParameters);
    final headers = await _headers();

    try {
      late final http.Response response;

      switch (method) {
        case 'GET':
          response = await _client.get(uri, headers: headers).timeout(timeout);
          break;
        case 'POST':
          response = await _client
              .post(
                uri,
                headers: headers,
                body: body == null ? null : jsonEncode(body),
              )
              .timeout(timeout);
          break;
        default:
          throw const ListenerApiException('Unsupported HTTP method');
      }

      return _parseResponse(response);
    } on TimeoutException {
      throw const ListenerApiException(
        'Scotch Launcher is unreachable (timeout)',
        statusCode: 408,
      );
    } on SocketException catch (e) {
      throw ListenerApiException(
        'Scotch Launcher is unreachable (error): ${e.message}',
      );
    } on FormatException catch (e) {
      throw ListenerApiException('Invalid JSON response: $e');
    } on ListenerApiException {
      rethrow;
    } catch (e) {
      throw ListenerApiException('Internal network error: $e');
    }
  }

  Map<String, dynamic> _parseResponse(http.Response response) {
    final body = response.body.trim();
    final decoded = body.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    final error =
        (decoded['message'] ?? decoded['rspDescription'] ?? 'Request failed')
            .toString();

    throw ListenerApiException(
      error,
      statusCode: response.statusCode,
      data: decoded,
    );
  }

  void dispose() => _client.close();
}

