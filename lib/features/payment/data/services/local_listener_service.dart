import '../../../../core/network/http_api_client.dart';
import '../../domain/listener_service.dart';

class LocalListenerService implements ListenerService {
  LocalListenerService(this._apiClient);

  final HttpApiClient _apiClient;

  @override
  Future<Map<String, dynamic>> performSale({
    required String transactionId,
    required double amount,
  }) {
    return _apiClient.post(
      'performSaleTransaction',
      body: {
        'transactionId': transactionId,
        'amount': amount,
      },
      includeApiKey: true,
    );
  }

  @override
  Future<Map<String, dynamic>> performSaleNoReceipt({
    required String transactionId,
    required double amount,
  }) {
    return _apiClient.post(
      'performSaleTransactionNoReceipt',
      body: {
        'transactionId': transactionId,
        'amount': amount,
      },
      includeApiKey: true,
    );
  }

  @override
  Future<Map<String, dynamic>> performPrint({
    required List<Map<String, dynamic>> printLines,
  }) {
    return _apiClient.post(
      'perform_print',
      body: printLines,
      includeApiKey: true,
    );
  }

  @override
  Future<Map<String, dynamic>> performSettlement() {
    return _apiClient.get('performSettlement', includeApiKey: true);
  }

  @override
  Future<Map<String, dynamic>> reprintLastReceipt() {
    return _apiClient.get('reprint_last_rcpt', includeApiKey: true);
  }
}
