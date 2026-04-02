import 'package:drift/drift.dart';

/// Cashier accounts table — who can log in to the POS.
class Cashiers extends Table {
  @override
  String get tableName => 'cashiers';

  TextColumn get cashierId => text().withLength(min: 1, max: 20)();
  TextColumn get cashierName => text().withLength(min: 1, max: 100)();
  TextColumn get password => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {cashierId};
}
