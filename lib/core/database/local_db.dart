import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

import '../../features/auth/data/tables/cashiers.dart';
import '../../features/auth/data/daos/cashiers_dao.dart';
import '../../features/basket/data/items.dart';
import '../../features/basket/data/daos/items_dao.dart';

part 'local_db.g.dart';

/// Central Drift database — shared infrastructure.
///
/// Registers tables from both features:
/// - [Cashiers] (auth feature) — who can log in
/// - [Items] (basket feature) — clothing product catalog
///
/// Seeds demo data on first run.
@DriftDatabase(
  tables: [Cashiers, Items],
  daos: [CashiersDao, ItemsDao],
)

// TODO: import azure_db and expose a class instance to our postgres database
class LocalDb extends _$LocalDb {
  LocalDb._() : super(_openConnection());

  static final LocalDb instance = LocalDb._();

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();

        await batch((b) {
          // ── Seed cashiers ─────────────────────────────
          b.insertAll(cashiers, [
            CashiersCompanion.insert(
              cashierId: '001',
              cashierName: 'Cashier One',
              password: '1234',
            ),
            CashiersCompanion.insert(
              cashierId: '002',
              cashierName: 'Cashier Two',
              password: '5678',
            ),
            CashiersCompanion.insert(
              cashierId: 'admin',
              cashierName: 'Admin',
              password: 'admin',
            ),
          ]);

          // ── Seed 5 clothing items (SKU 01–05) ─────────
          b.insertAll(items, [
            ItemsCompanion.insert(
              sku: '01',
              name: 'Pep Basic T-Shirt',
              size: 'M',
              colour: 'White',
              price: 49.99,
            ),
            ItemsCompanion.insert(
              sku: '02',
              name: 'Denim Jeans Straight Fit',
              size: '32',
              colour: 'Blue',
              price: 199.99,
            ),
            ItemsCompanion.insert(
              sku: '03',
              name: 'Hooded Zip Sweater',
              size: 'L',
              colour: 'Charcoal',
              price: 149.99,
            ),
            ItemsCompanion.insert(
              sku: '04',
              name: 'Cotton Cargo Shorts',
              size: 'M',
              colour: 'Khaki',
              price: 129.99,
            ),
            ItemsCompanion.insert(
              sku: '05',
              name: 'Fleece Track Pants',
              size: 'XL',
              colour: 'Black',
              price: 179.99,
            ),
          ]);
        });
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = Directory.current.path;
    final file = File(p.join(dbFolder, 'pepkor_pos.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
