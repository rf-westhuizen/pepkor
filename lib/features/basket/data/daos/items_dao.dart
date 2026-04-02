import 'package:drift/drift.dart';

import '../../../../core/database/local_db.dart';
import '../items.dart';

part 'items_dao.g.dart';

/// Queries for product lookup by SKU.
@DriftAccessor(tables: [Items])
class ItemsDao extends DatabaseAccessor<LocalDb> with _$ItemsDaoMixin {
  ItemsDao(super.db);

  /// Look up a clothing item by its SKU / barcode.
  ///
  /// Returns `null` if no product matches - the ViewModel
  /// decides how to handle that (show error state).
  Future<Item?> findBySku(String sku) async {
    return (select(items)..where((i) => i.sku.equals(sku)))
        .getSingleOrNull();
  }
}
