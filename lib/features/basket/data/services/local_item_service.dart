import '../../domain/basket_state.dart';
import '../../domain/item_service.dart';
import '../daos/items_dao.dart';

/// Looks up items from the local SQLite database.
///
/// Chosen when bootstrap backend mode is local.
class LocalItemService implements ItemService {
  LocalItemService(this._itemsDao);

  final ItemsDao _itemsDao;

  @override
  Future<BasketLine?> lookupSku(String sku) async {
    final item = await _itemsDao.findBySku(sku);
    if (item == null) return null;

    return BasketLine(
      sku: item.sku,
      name: item.name,
      size: item.size,
      colour: item.colour,
      unitPrice: item.price,
      vatRate: item.vatRate,
      quantity: 1,
    );
  }
}
