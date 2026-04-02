import 'basket_state.dart';

/// Contract for item lookup - same pattern as [AuthService].
///
/// The ViewModel depends on this interface, never on a concrete
/// class. The provider decides which implementation to use
/// based on app bootstrap configuration.
///
/// Returns a [BasketLine] ready to add to the basket,
/// or `null` if the SKU was not found.
abstract class ItemService {
  Future<BasketLine?> lookupSku(String sku);
}
