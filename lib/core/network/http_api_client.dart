import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

class HttpApiClient {
  HttpApiClient({
    this.baseUrl,
    this.host,
    this.port,
    this.scheme = 'http',
    this.timeout = const Duration(seconds: 60),
    this.defaultHeaders,
    this.apiKeyProvider,
    http.Client? client,
  }) : _client = client ?? http.Client() {
    if ((baseUrl == null || baseUrl!.isEmpty) && (host == null || host!.isEmpty)) {
      throw ArgumentError('Provide either baseUrl or host.');
    }
  }

  final String? baseUrl;
  final String? host;
  final int? port;
  final String scheme;
  final Duration timeout;
  final Map<String, String>? defaultHeaders;
  final Future<String?> Function()? apiKeyProvider;
  final http.Client _client;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? queryParameters,
    bool includeApiKey = false,
    Map<String, String>? headers,
  }) {
    return _request(
      method: 'GET',
      path: path,
      queryParameters: queryParameters,
      includeApiKey: includeApiKey,
      headers: headers,
    );
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Object? body,
    Map<String, String>? queryParameters,
    bool includeApiKey = false,
    Map<String, String>? headers,
  }) {
    return _request(
      method: 'POST',
      path: path,
      body: body,
      queryParameters: queryParameters,
      includeApiKey: includeApiKey,
      headers: headers,
    );
  }

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    Object? body,
    Map<String, String>? queryParameters,
    required bool includeApiKey,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters: queryParameters);
    final requestHeaders = await _headers(
      includeApiKey: includeApiKey,
      extraHeaders: headers,
    );

    try {
      late final http.Response response;

      switch (method) {
        case 'GET':
          response = await _client.get(uri, headers: requestHeaders).timeout(timeout);
          break;
        case 'POST':
          response = await _client
              .post(
                uri,
                headers: requestHeaders,
                body: body == null ? null : jsonEncode(body),
              )
              .timeout(timeout);
          break;
        default:
          throw const ApiException('Unsupported HTTP method');
      }

      return _parseResponse(response);
    } on TimeoutException {
      throw const ApiException(
        'Request timed out',
        statusCode: 408,
      );
    } on SocketException catch (e) {
      throw ApiException('Network unreachable: ${e.message}');
    } on FormatException catch (e) {
      throw ApiException('Invalid JSON response: $e');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  Uri _buildUri(
    String path, {
    Map<String, String>? queryParameters,
  }) {
    if (baseUrl != null && baseUrl!.isNotEmpty) {
      final normalizedPath = path.startsWith('/') ? path : '/$path';
      return Uri.parse('${baseUrl!}$normalizedPath')
          .replace(queryParameters: queryParameters);
    }

    return Uri(
      scheme: scheme,
      host: host!,
      port: port,
      path: path,
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, String>> _headers({
    required bool includeApiKey,
    Map<String, String>? extraHeaders,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      ...?defaultHeaders,
      ...?extraHeaders,
    };

    if (includeApiKey) {
      final key = await apiKeyProvider?.call();
      if (key != null && key.isNotEmpty) {
        headers['apiKey'] = key;
      }
    }

    return headers;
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

    throw ApiException(
      error,
      statusCode: response.statusCode,
      data: decoded,
    );
  }

  void dispose() => _client.close();
}
