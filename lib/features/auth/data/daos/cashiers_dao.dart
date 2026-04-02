import 'package:drift/drift.dart';

import '../../../../core/database/local_db.dart';
import '../tables/cashiers.dart';

part 'cashiers_dao.g.dart';

/// Auth-specific queries against the [Cashiers] table.
@DriftAccessor(
    tables: [Cashiers]
)

class CashiersDao extends DatabaseAccessor<LocalDb> with _$CashiersDaoMixin {
  CashiersDao(super.db);

  Future<Cashier?> findByCredentials(
    String cashierId,
    String password,
  ) async {
    return (select(cashiers)
          ..where(
            (c) =>
                c.cashierId.equals(cashierId) &
                c.password.equals(password) &
                c.isActive.equals(true),
          ))
        .getSingleOrNull();
  }
}
