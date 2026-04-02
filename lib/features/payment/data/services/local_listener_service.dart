import '../../../../core/network/listener_api_client.dart';
import '../../domain/listener_service.dart';

class LocalListenerService implements ListenerService {
  LocalListenerService(this._apiClient);

  final ListenerApiClient _apiClient;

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
    );
  }

  @override
  Future<Map<String, dynamic>> performPrint({
    required List<Map<String, dynamic>> printLines,
  }) {
    return _apiClient.post('perform_print', body: printLines);
  }

  @override
  Future<Map<String, dynamic>> performSettlement() {
    return _apiClient.get('performSettlement');
  }

  @override
  Future<Map<String, dynamic>> reprintLastReceipt() {
    return _apiClient.get('reprint_last_rcpt');
  }
}
