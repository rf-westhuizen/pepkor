import 'package:drift/drift.dart';

/// Product catalog table — clothing items sold at Pep stores.
class Items extends Table {
  @override
  String get tableName => 'items';

  /// SKU / barcode the cashier scans (e.g. '01', '02').
  TextColumn get sku => text().withLength(min: 1, max: 20)();

  /// Product display name.
  TextColumn get name => text().withLength(min: 1, max: 200)();

  /// Garment size (e.g. 'S', 'M', 'L', 'XL', '32').
  TextColumn get size => text().withLength(min: 1, max: 10)();

  /// Colour of the item.
  TextColumn get colour => text().withLength(min: 1, max: 50)();

  /// Selling price in rands.
  RealColumn get price => real()();

  /// VAT rate as a decimal (0.15 = 15%).
  RealColumn get vatRate => real().withDefault(const Constant(0.15))();

  @override
  Set<Column> get primaryKey => {sku};
}
