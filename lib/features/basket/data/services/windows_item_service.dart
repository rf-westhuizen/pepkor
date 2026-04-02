import '../../../../core/network/api_exception.dart';
import '../../../../core/network/http_api_client.dart';
import '../../domain/basket_state.dart';
import '../../domain/item_service.dart';

/// Looks up items from the remote Windows API.
///
/// Chosen when bootstrap backend mode is windowsApi.
class WindowsItemService implements ItemService {
  WindowsItemService(this._apiClient);

  final HttpApiClient _apiClient;

  @override
  Future<BasketLine?> lookupSku(String sku) async {
    try {
      final response = await _apiClient.get('/items/$sku');

      return BasketLine(
        sku: response['sku'] as String,
        name: response['name'] as String,
        size: response['size'] as String,
        colour: response['colour'] as String,
        unitPrice: (response['price'] as num).toDouble(),
        vatRate: (response['vatRate'] as num?)?.toDouble() ?? 0.15,
        quantity: 1,
      );
    } on ApiException {
      return null; // Item not found or API error
    }
  }
}
