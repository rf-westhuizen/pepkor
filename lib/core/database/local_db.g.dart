// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_db.dart';

// ignore_for_file: type=lint
class $CashiersTable extends Cashiers with TableInfo<$CashiersTable, Cashier> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashiersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cashierIdMeta =
      const VerificationMeta('cashierId');
  @override
  late final GeneratedColumn<String> cashierId = GeneratedColumn<String>(
      'cashier_id', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 20),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _cashierNameMeta =
      const VerificationMeta('cashierName');
  @override
  late final GeneratedColumn<String> cashierName = GeneratedColumn<String>(
      'cashier_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _passwordMeta =
      const VerificationMeta('password');
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
      'password', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [cashierId, cashierName, password, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cashiers';
  @override
  VerificationContext validateIntegrity(Insertable<Cashier> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cashier_id')) {
      context.handle(_cashierIdMeta,
          cashierId.isAcceptableOrUnknown(data['cashier_id']!, _cashierIdMeta));
    } else if (isInserting) {
      context.missing(_cashierIdMeta);
    }
    if (data.containsKey('cashier_name')) {
      context.handle(
          _cashierNameMeta,
          cashierName.isAcceptableOrUnknown(
              data['cashier_name']!, _cashierNameMeta));
    } else if (isInserting) {
      context.missing(_cashierNameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(_passwordMeta,
          password.isAcceptableOrUnknown(data['password']!, _passwordMeta));
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cashierId};
  @override
  Cashier map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cashier(
      cashierId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cashier_id'])!,
      cashierName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cashier_name'])!,
      password: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}password'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $CashiersTable createAlias(String alias) {
    return $CashiersTable(attachedDatabase, alias);
  }
}

class Cashier extends DataClass implements Insertable<Cashier> {
  final String cashierId;
  final String cashierName;
  final String password;
  final bool isActive;
  const Cashier(
      {required this.cashierId,
      required this.cashierName,
      required this.password,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cashier_id'] = Variable<String>(cashierId);
    map['cashier_name'] = Variable<String>(cashierName);
    map['password'] = Variable<String>(password);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  CashiersCompanion toCompanion(bool nullToAbsent) {
    return CashiersCompanion(
      cashierId: Value(cashierId),
      cashierName: Value(cashierName),
      password: Value(password),
      isActive: Value(isActive),
    );
  }

  factory Cashier.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cashier(
      cashierId: serializer.fromJson<String>(json['cashierId']),
      cashierName: serializer.fromJson<String>(json['cashierName']),
      password: serializer.fromJson<String>(json['password']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cashierId': serializer.toJson<String>(cashierId),
      'cashierName': serializer.toJson<String>(cashierName),
      'password': serializer.toJson<String>(password),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Cashier copyWith(
          {String? cashierId,
          String? cashierName,
          String? password,
          bool? isActive}) =>
      Cashier(
        cashierId: cashierId ?? this.cashierId,
        cashierName: cashierName ?? this.cashierName,
        password: password ?? this.password,
        isActive: isActive ?? this.isActive,
      );
  Cashier copyWithCompanion(CashiersCompanion data) {
    return Cashier(
      cashierId: data.cashierId.present ? data.cashierId.value : this.cashierId,
      cashierName:
          data.cashierName.present ? data.cashierName.value : this.cashierName,
      password: data.password.present ? data.password.value : this.password,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cashier(')
          ..write('cashierId: $cashierId, ')
          ..write('cashierName: $cashierName, ')
          ..write('password: $password, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cashierId, cashierName, password, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cashier &&
          other.cashierId == this.cashierId &&
          other.cashierName == this.cashierName &&
          other.password == this.password &&
          other.isActive == this.isActive);
}

class CashiersCompanion extends UpdateCompanion<Cashier> {
  final Value<String> cashierId;
  final Value<String> cashierName;
  final Value<String> password;
  final Value<bool> isActive;
  final Value<int> rowid;
  const CashiersCompanion({
    this.cashierId = const Value.absent(),
    this.cashierName = const Value.absent(),
    this.password = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CashiersCompanion.insert({
    required String cashierId,
    required String cashierName,
    required String password,
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : cashierId = Value(cashierId),
        cashierName = Value(cashierName),
        password = Value(password);
  static Insertable<Cashier> custom({
    Expression<String>? cashierId,
    Expression<String>? cashierName,
    Expression<String>? password,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cashierId != null) 'cashier_id': cashierId,
      if (cashierName != null) 'cashier_name': cashierName,
      if (password != null) 'password': password,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CashiersCompanion copyWith(
      {Value<String>? cashierId,
      Value<String>? cashierName,
      Value<String>? password,
      Value<bool>? isActive,
      Value<int>? rowid}) {
    return CashiersCompanion(
      cashierId: cashierId ?? this.cashierId,
      cashierName: cashierName ?? this.cashierName,
      password: password ?? this.password,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cashierId.present) {
      map['cashier_id'] = Variable<String>(cashierId.value);
    }
    if (cashierName.present) {
      map['cashier_name'] = Variable<String>(cashierName.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashiersCompanion(')
          ..write('cashierId: $cashierId, ')
          ..write('cashierName: $cashierName, ')
          ..write('password: $password, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemsTable extends Items with TableInfo<$ItemsTable, Item> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _skuMeta = const VerificationMeta('sku');
  @override
  late final GeneratedColumn<String> sku = GeneratedColumn<String>(
      'sku', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 20),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<String> size = GeneratedColumn<String>(
      'size', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 10),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _colourMeta = const VerificationMeta('colour');
  @override
  late final GeneratedColumn<String> colour = GeneratedColumn<String>(
      'colour', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _vatRateMeta =
      const VerificationMeta('vatRate');
  @override
  late final GeneratedColumn<double> vatRate = GeneratedColumn<double>(
      'vat_rate', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.15));
  @override
  List<GeneratedColumn> get $columns =>
      [sku, name, size, colour, price, vatRate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items';
  @override
  VerificationContext validateIntegrity(Insertable<Item> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sku')) {
      context.handle(
          _skuMeta, sku.isAcceptableOrUnknown(data['sku']!, _skuMeta));
    } else if (isInserting) {
      context.missing(_skuMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('size')) {
      context.handle(
          _sizeMeta, size.isAcceptableOrUnknown(data['size']!, _sizeMeta));
    } else if (isInserting) {
      context.missing(_sizeMeta);
    }
    if (data.containsKey('colour')) {
      context.handle(_colourMeta,
          colour.isAcceptableOrUnknown(data['colour']!, _colourMeta));
    } else if (isInserting) {
      context.missing(_colourMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('vat_rate')) {
      context.handle(_vatRateMeta,
          vatRate.isAcceptableOrUnknown(data['vat_rate']!, _vatRateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sku};
  @override
  Item map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Item(
      sku: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sku'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      size: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}size'])!,
      colour: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}colour'])!,
      price: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      vatRate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vat_rate'])!,
    );
  }

  @override
  $ItemsTable createAlias(String alias) {
    return $ItemsTable(attachedDatabase, alias);
  }
}

class Item extends DataClass implements Insertable<Item> {
  /// SKU / barcode the cashier scans (e.g. '01', '02').
  final String sku;

  /// Product display name.
  final String name;

  /// Garment size (e.g. 'S', 'M', 'L', 'XL', '32').
  final String size;

  /// Colour of the item.
  final String colour;

  /// Selling price in rands.
  final double price;

  /// VAT rate as a decimal (0.15 = 15%).
  final double vatRate;
  const Item(
      {required this.sku,
      required this.name,
      required this.size,
      required this.colour,
      required this.price,
      required this.vatRate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sku'] = Variable<String>(sku);
    map['name'] = Variable<String>(name);
    map['size'] = Variable<String>(size);
    map['colour'] = Variable<String>(colour);
    map['price'] = Variable<double>(price);
    map['vat_rate'] = Variable<double>(vatRate);
    return map;
  }

  ItemsCompanion toCompanion(bool nullToAbsent) {
    return ItemsCompanion(
      sku: Value(sku),
      name: Value(name),
      size: Value(size),
      colour: Value(colour),
      price: Value(price),
      vatRate: Value(vatRate),
    );
  }

  factory Item.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Item(
      sku: serializer.fromJson<String>(json['sku']),
      name: serializer.fromJson<String>(json['name']),
      size: serializer.fromJson<String>(json['size']),
      colour: serializer.fromJson<String>(json['colour']),
      price: serializer.fromJson<double>(json['price']),
      vatRate: serializer.fromJson<double>(json['vatRate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sku': serializer.toJson<String>(sku),
      'name': serializer.toJson<String>(name),
      'size': serializer.toJson<String>(size),
      'colour': serializer.toJson<String>(colour),
      'price': serializer.toJson<double>(price),
      'vatRate': serializer.toJson<double>(vatRate),
    };
  }

  Item copyWith(
          {String? sku,
          String? name,
          String? size,
          String? colour,
          double? price,
          double? vatRate}) =>
      Item(
        sku: sku ?? this.sku,
        name: name ?? this.name,
        size: size ?? this.size,
        colour: colour ?? this.colour,
        price: price ?? this.price,
        vatRate: vatRate ?? this.vatRate,
      );
  Item copyWithCompanion(ItemsCompanion data) {
    return Item(
      sku: data.sku.present ? data.sku.value : this.sku,
      name: data.name.present ? data.name.value : this.name,
      size: data.size.present ? data.size.value : this.size,
      colour: data.colour.present ? data.colour.value : this.colour,
      price: data.price.present ? data.price.value : this.price,
      vatRate: data.vatRate.present ? data.vatRate.value : this.vatRate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Item(')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('size: $size, ')
          ..write('colour: $colour, ')
          ..write('price: $price, ')
          ..write('vatRate: $vatRate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sku, name, size, colour, price, vatRate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Item &&
          other.sku == this.sku &&
          other.name == this.name &&
          other.size == this.size &&
          other.colour == this.colour &&
          other.price == this.price &&
          other.vatRate == this.vatRate);
}

class ItemsCompanion extends UpdateCompanion<Item> {
  final Value<String> sku;
  final Value<String> name;
  final Value<String> size;
  final Value<String> colour;
  final Value<double> price;
  final Value<double> vatRate;
  final Value<int> rowid;
  const ItemsCompanion({
    this.sku = const Value.absent(),
    this.name = const Value.absent(),
    this.size = const Value.absent(),
    this.colour = const Value.absent(),
    this.price = const Value.absent(),
    this.vatRate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemsCompanion.insert({
    required String sku,
    required String name,
    required String size,
    required String colour,
    required double price,
    this.vatRate = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : sku = Value(sku),
        name = Value(name),
        size = Value(size),
        colour = Value(colour),
        price = Value(price);
  static Insertable<Item> custom({
    Expression<String>? sku,
    Expression<String>? name,
    Expression<String>? size,
    Expression<String>? colour,
    Expression<double>? price,
    Expression<double>? vatRate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sku != null) 'sku': sku,
      if (name != null) 'name': name,
      if (size != null) 'size': size,
      if (colour != null) 'colour': colour,
      if (price != null) 'price': price,
      if (vatRate != null) 'vat_rate': vatRate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemsCompanion copyWith(
      {Value<String>? sku,
      Value<String>? name,
      Value<String>? size,
      Value<String>? colour,
      Value<double>? price,
      Value<double>? vatRate,
      Value<int>? rowid}) {
    return ItemsCompanion(
      sku: sku ?? this.sku,
      name: name ?? this.name,
      size: size ?? this.size,
      colour: colour ?? this.colour,
      price: price ?? this.price,
      vatRate: vatRate ?? this.vatRate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sku.present) {
      map['sku'] = Variable<String>(sku.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (size.present) {
      map['size'] = Variable<String>(size.value);
    }
    if (colour.present) {
      map['colour'] = Variable<String>(colour.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (vatRate.present) {
      map['vat_rate'] = Variable<double>(vatRate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsCompanion(')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('size: $size, ')
          ..write('colour: $colour, ')
          ..write('price: $price, ')
          ..write('vatRate: $vatRate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDb extends GeneratedDatabase {
  _$LocalDb(QueryExecutor e) : super(e);
  $LocalDbManager get managers => $LocalDbManager(this);
  late final $CashiersTable cashiers = $CashiersTable(this);
  late final $ItemsTable items = $ItemsTable(this);
  late final CashiersDao cashiersDao = CashiersDao(this as LocalDb);
  late final ItemsDao itemsDao = ItemsDao(this as LocalDb);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cashiers, items];
}

typedef $$CashiersTableCreateCompanionBuilder = CashiersCompanion Function({
  required String cashierId,
  required String cashierName,
  required String password,
  Value<bool> isActive,
  Value<int> rowid,
});
typedef $$CashiersTableUpdateCompanionBuilder = CashiersCompanion Function({
  Value<String> cashierId,
  Value<String> cashierName,
  Value<String> password,
  Value<bool> isActive,
  Value<int> rowid,
});

class $$CashiersTableFilterComposer
    extends Composer<_$LocalDb, $CashiersTable> {
  $$CashiersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cashierId => $composableBuilder(
      column: $table.cashierId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cashierName => $composableBuilder(
      column: $table.cashierName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get password => $composableBuilder(
      column: $table.password, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));
}

class $$CashiersTableOrderingComposer
    extends Composer<_$LocalDb, $CashiersTable> {
  $$CashiersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cashierId => $composableBuilder(
      column: $table.cashierId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cashierName => $composableBuilder(
      column: $table.cashierName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get password => $composableBuilder(
      column: $table.password, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $$CashiersTableAnnotationComposer
    extends Composer<_$LocalDb, $CashiersTable> {
  $$CashiersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cashierId =>
      $composableBuilder(column: $table.cashierId, builder: (column) => column);

  GeneratedColumn<String> get cashierName => $composableBuilder(
      column: $table.cashierName, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$CashiersTableTableManager extends RootTableManager<
    _$LocalDb,
    $CashiersTable,
    Cashier,
    $$CashiersTableFilterComposer,
    $$CashiersTableOrderingComposer,
    $$CashiersTableAnnotationComposer,
    $$CashiersTableCreateCompanionBuilder,
    $$CashiersTableUpdateCompanionBuilder,
    (Cashier, BaseReferences<_$LocalDb, $CashiersTable, Cashier>),
    Cashier,
    PrefetchHooks Function()> {
  $$CashiersTableTableManager(_$LocalDb db, $CashiersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashiersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashiersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashiersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cashierId = const Value.absent(),
            Value<String> cashierName = const Value.absent(),
            Value<String> password = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CashiersCompanion(
            cashierId: cashierId,
            cashierName: cashierName,
            password: password,
            isActive: isActive,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String cashierId,
            required String cashierName,
            required String password,
            Value<bool> isActive = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CashiersCompanion.insert(
            cashierId: cashierId,
            cashierName: cashierName,
            password: password,
            isActive: isActive,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CashiersTableProcessedTableManager = ProcessedTableManager<
    _$LocalDb,
    $CashiersTable,
    Cashier,
    $$CashiersTableFilterComposer,
    $$CashiersTableOrderingComposer,
    $$CashiersTableAnnotationComposer,
    $$CashiersTableCreateCompanionBuilder,
    $$CashiersTableUpdateCompanionBuilder,
    (Cashier, BaseReferences<_$LocalDb, $CashiersTable, Cashier>),
    Cashier,
    PrefetchHooks Function()>;
typedef $$ItemsTableCreateCompanionBuilder = ItemsCompanion Function({
  required String sku,
  required String name,
  required String size,
  required String colour,
  required double price,
  Value<double> vatRate,
  Value<int> rowid,
});
typedef $$ItemsTableUpdateCompanionBuilder = ItemsCompanion Function({
  Value<String> sku,
  Value<String> name,
  Value<String> size,
  Value<String> colour,
  Value<double> price,
  Value<double> vatRate,
  Value<int> rowid,
});

class $$ItemsTableFilterComposer extends Composer<_$LocalDb, $ItemsTable> {
  $$ItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get size => $composableBuilder(
      column: $table.size, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get colour => $composableBuilder(
      column: $table.colour, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get vatRate => $composableBuilder(
      column: $table.vatRate, builder: (column) => ColumnFilters(column));
}

class $$ItemsTableOrderingComposer extends Composer<_$LocalDb, $ItemsTable> {
  $$ItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get size => $composableBuilder(
      column: $table.size, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get colour => $composableBuilder(
      column: $table.colour, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get price => $composableBuilder(
      column: $table.price, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get vatRate => $composableBuilder(
      column: $table.vatRate, builder: (column) => ColumnOrderings(column));
}

class $$ItemsTableAnnotationComposer extends Composer<_$LocalDb, $ItemsTable> {
  $$ItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sku =>
      $composableBuilder(column: $table.sku, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get colour =>
      $composableBuilder(column: $table.colour, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<double> get vatRate =>
      $composableBuilder(column: $table.vatRate, builder: (column) => column);
}

class $$ItemsTableTableManager extends RootTableManager<
    _$LocalDb,
    $ItemsTable,
    Item,
    $$ItemsTableFilterComposer,
    $$ItemsTableOrderingComposer,
    $$ItemsTableAnnotationComposer,
    $$ItemsTableCreateCompanionBuilder,
    $$ItemsTableUpdateCompanionBuilder,
    (Item, BaseReferences<_$LocalDb, $ItemsTable, Item>),
    Item,
    PrefetchHooks Function()> {
  $$ItemsTableTableManager(_$LocalDb db, $ItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> sku = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> size = const Value.absent(),
            Value<String> colour = const Value.absent(),
            Value<double> price = const Value.absent(),
            Value<double> vatRate = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemsCompanion(
            sku: sku,
            name: name,
            size: size,
            colour: colour,
            price: price,
            vatRate: vatRate,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String sku,
            required String name,
            required String size,
            required String colour,
            required double price,
            Value<double> vatRate = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemsCompanion.insert(
            sku: sku,
            name: name,
            size: size,
            colour: colour,
            price: price,
            vatRate: vatRate,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ItemsTableProcessedTableManager = ProcessedTableManager<
    _$LocalDb,
    $ItemsTable,
    Item,
    $$ItemsTableFilterComposer,
    $$ItemsTableOrderingComposer,
    $$ItemsTableAnnotationComposer,
    $$ItemsTableCreateCompanionBuilder,
    $$ItemsTableUpdateCompanionBuilder,
    (Item, BaseReferences<_$LocalDb, $ItemsTable, Item>),
    Item,
    PrefetchHooks Function()>;

class $LocalDbManager {
  final _$LocalDb _db;
  $LocalDbManager(this._db);
  $$CashiersTableTableManager get cashiers =>
      $$CashiersTableTableManager(_db, _db.cashiers);
  $$ItemsTableTableManager get items =>
      $$ItemsTableTableManager(_db, _db.items);
}
