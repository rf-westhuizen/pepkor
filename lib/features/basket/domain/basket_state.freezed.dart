// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$BasketLine {
  String get sku => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get size => throw _privateConstructorUsedError;
  String get colour => throw _privateConstructorUsedError;
  double get unitPrice => throw _privateConstructorUsedError;
  double get vatRate => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  /// Create a copy of BasketLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasketLineCopyWith<BasketLine> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketLineCopyWith<$Res> {
  factory $BasketLineCopyWith(
          BasketLine value, $Res Function(BasketLine) then) =
      _$BasketLineCopyWithImpl<$Res, BasketLine>;
  @useResult
  $Res call(
      {String sku,
      String name,
      String size,
      String colour,
      double unitPrice,
      double vatRate,
      int quantity});
}

/// @nodoc
class _$BasketLineCopyWithImpl<$Res, $Val extends BasketLine>
    implements $BasketLineCopyWith<$Res> {
  _$BasketLineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sku = null,
    Object? name = null,
    Object? size = null,
    Object? colour = null,
    Object? unitPrice = null,
    Object? vatRate = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      colour: null == colour
          ? _value.colour
          : colour // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      vatRate: null == vatRate
          ? _value.vatRate
          : vatRate // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BasketLineImplCopyWith<$Res>
    implements $BasketLineCopyWith<$Res> {
  factory _$$BasketLineImplCopyWith(
          _$BasketLineImpl value, $Res Function(_$BasketLineImpl) then) =
      __$$BasketLineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String sku,
      String name,
      String size,
      String colour,
      double unitPrice,
      double vatRate,
      int quantity});
}

/// @nodoc
class __$$BasketLineImplCopyWithImpl<$Res>
    extends _$BasketLineCopyWithImpl<$Res, _$BasketLineImpl>
    implements _$$BasketLineImplCopyWith<$Res> {
  __$$BasketLineImplCopyWithImpl(
      _$BasketLineImpl _value, $Res Function(_$BasketLineImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasketLine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sku = null,
    Object? name = null,
    Object? size = null,
    Object? colour = null,
    Object? unitPrice = null,
    Object? vatRate = null,
    Object? quantity = null,
  }) {
    return _then(_$BasketLineImpl(
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      size: null == size
          ? _value.size
          : size // ignore: cast_nullable_to_non_nullable
              as String,
      colour: null == colour
          ? _value.colour
          : colour // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      vatRate: null == vatRate
          ? _value.vatRate
          : vatRate // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$BasketLineImpl implements _BasketLine {
  const _$BasketLineImpl(
      {required this.sku,
      required this.name,
      required this.size,
      required this.colour,
      required this.unitPrice,
      required this.vatRate,
      required this.quantity});

  @override
  final String sku;
  @override
  final String name;
  @override
  final String size;
  @override
  final String colour;
  @override
  final double unitPrice;
  @override
  final double vatRate;
  @override
  final int quantity;

  @override
  String toString() {
    return 'BasketLine(sku: $sku, name: $name, size: $size, colour: $colour, unitPrice: $unitPrice, vatRate: $vatRate, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketLineImpl &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.colour, colour) || other.colour == colour) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.vatRate, vatRate) || other.vatRate == vatRate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, sku, name, size, colour, unitPrice, vatRate, quantity);

  /// Create a copy of BasketLine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketLineImplCopyWith<_$BasketLineImpl> get copyWith =>
      __$$BasketLineImplCopyWithImpl<_$BasketLineImpl>(this, _$identity);
}

abstract class _BasketLine implements BasketLine {
  const factory _BasketLine(
      {required final String sku,
      required final String name,
      required final String size,
      required final String colour,
      required final double unitPrice,
      required final double vatRate,
      required final int quantity}) = _$BasketLineImpl;

  @override
  String get sku;
  @override
  String get name;
  @override
  String get size;
  @override
  String get colour;
  @override
  double get unitPrice;
  @override
  double get vatRate;
  @override
  int get quantity;

  /// Create a copy of BasketLine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketLineImplCopyWith<_$BasketLineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$BasketState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() empty,
    required TResult Function(List<BasketLine> lines, double subtotal,
            double totalVat, double grandTotal, int itemCount)
        active,
    required TResult Function(double grandTotal, int itemCount) checkedOut,
    required TResult Function(String message, List<BasketLine> lines) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? empty,
    TResult? Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult? Function(double grandTotal, int itemCount)? checkedOut,
    TResult? Function(String message, List<BasketLine> lines)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? empty,
    TResult Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult Function(double grandTotal, int itemCount)? checkedOut,
    TResult Function(String message, List<BasketLine> lines)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BasketStateEmpty value) empty,
    required TResult Function(BasketStateActive value) active,
    required TResult Function(BasketStateCheckedOut value) checkedOut,
    required TResult Function(BasketStateError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BasketStateEmpty value)? empty,
    TResult? Function(BasketStateActive value)? active,
    TResult? Function(BasketStateCheckedOut value)? checkedOut,
    TResult? Function(BasketStateError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BasketStateEmpty value)? empty,
    TResult Function(BasketStateActive value)? active,
    TResult Function(BasketStateCheckedOut value)? checkedOut,
    TResult Function(BasketStateError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketStateCopyWith<$Res> {
  factory $BasketStateCopyWith(
          BasketState value, $Res Function(BasketState) then) =
      _$BasketStateCopyWithImpl<$Res, BasketState>;
}

/// @nodoc
class _$BasketStateCopyWithImpl<$Res, $Val extends BasketState>
    implements $BasketStateCopyWith<$Res> {
  _$BasketStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$BasketStateEmptyImplCopyWith<$Res> {
  factory _$$BasketStateEmptyImplCopyWith(_$BasketStateEmptyImpl value,
          $Res Function(_$BasketStateEmptyImpl) then) =
      __$$BasketStateEmptyImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$BasketStateEmptyImplCopyWithImpl<$Res>
    extends _$BasketStateCopyWithImpl<$Res, _$BasketStateEmptyImpl>
    implements _$$BasketStateEmptyImplCopyWith<$Res> {
  __$$BasketStateEmptyImplCopyWithImpl(_$BasketStateEmptyImpl _value,
      $Res Function(_$BasketStateEmptyImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$BasketStateEmptyImpl implements BasketStateEmpty {
  const _$BasketStateEmptyImpl();

  @override
  String toString() {
    return 'BasketState.empty()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$BasketStateEmptyImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() empty,
    required TResult Function(List<BasketLine> lines, double subtotal,
            double totalVat, double grandTotal, int itemCount)
        active,
    required TResult Function(double grandTotal, int itemCount) checkedOut,
    required TResult Function(String message, List<BasketLine> lines) error,
  }) {
    return empty();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? empty,
    TResult? Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult? Function(double grandTotal, int itemCount)? checkedOut,
    TResult? Function(String message, List<BasketLine> lines)? error,
  }) {
    return empty?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? empty,
    TResult Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult Function(double grandTotal, int itemCount)? checkedOut,
    TResult Function(String message, List<BasketLine> lines)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BasketStateEmpty value) empty,
    required TResult Function(BasketStateActive value) active,
    required TResult Function(BasketStateCheckedOut value) checkedOut,
    required TResult Function(BasketStateError value) error,
  }) {
    return empty(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BasketStateEmpty value)? empty,
    TResult? Function(BasketStateActive value)? active,
    TResult? Function(BasketStateCheckedOut value)? checkedOut,
    TResult? Function(BasketStateError value)? error,
  }) {
    return empty?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BasketStateEmpty value)? empty,
    TResult Function(BasketStateActive value)? active,
    TResult Function(BasketStateCheckedOut value)? checkedOut,
    TResult Function(BasketStateError value)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty(this);
    }
    return orElse();
  }
}

abstract class BasketStateEmpty implements BasketState {
  const factory BasketStateEmpty() = _$BasketStateEmptyImpl;
}

/// @nodoc
abstract class _$$BasketStateActiveImplCopyWith<$Res> {
  factory _$$BasketStateActiveImplCopyWith(_$BasketStateActiveImpl value,
          $Res Function(_$BasketStateActiveImpl) then) =
      __$$BasketStateActiveImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<BasketLine> lines,
      double subtotal,
      double totalVat,
      double grandTotal,
      int itemCount});
}

/// @nodoc
class __$$BasketStateActiveImplCopyWithImpl<$Res>
    extends _$BasketStateCopyWithImpl<$Res, _$BasketStateActiveImpl>
    implements _$$BasketStateActiveImplCopyWith<$Res> {
  __$$BasketStateActiveImplCopyWithImpl(_$BasketStateActiveImpl _value,
      $Res Function(_$BasketStateActiveImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lines = null,
    Object? subtotal = null,
    Object? totalVat = null,
    Object? grandTotal = null,
    Object? itemCount = null,
  }) {
    return _then(_$BasketStateActiveImpl(
      lines: null == lines
          ? _value._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<BasketLine>,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      totalVat: null == totalVat
          ? _value.totalVat
          : totalVat // ignore: cast_nullable_to_non_nullable
              as double,
      grandTotal: null == grandTotal
          ? _value.grandTotal
          : grandTotal // ignore: cast_nullable_to_non_nullable
              as double,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$BasketStateActiveImpl implements BasketStateActive {
  const _$BasketStateActiveImpl(
      {required final List<BasketLine> lines,
      required this.subtotal,
      required this.totalVat,
      required this.grandTotal,
      required this.itemCount})
      : _lines = lines;

  final List<BasketLine> _lines;
  @override
  List<BasketLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  final double subtotal;
  @override
  final double totalVat;
  @override
  final double grandTotal;
  @override
  final int itemCount;

  @override
  String toString() {
    return 'BasketState.active(lines: $lines, subtotal: $subtotal, totalVat: $totalVat, grandTotal: $grandTotal, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketStateActiveImpl &&
            const DeepCollectionEquality().equals(other._lines, _lines) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.totalVat, totalVat) ||
                other.totalVat == totalVat) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_lines),
      subtotal,
      totalVat,
      grandTotal,
      itemCount);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketStateActiveImplCopyWith<_$BasketStateActiveImpl> get copyWith =>
      __$$BasketStateActiveImplCopyWithImpl<_$BasketStateActiveImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() empty,
    required TResult Function(List<BasketLine> lines, double subtotal,
            double totalVat, double grandTotal, int itemCount)
        active,
    required TResult Function(double grandTotal, int itemCount) checkedOut,
    required TResult Function(String message, List<BasketLine> lines) error,
  }) {
    return active(lines, subtotal, totalVat, grandTotal, itemCount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? empty,
    TResult? Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult? Function(double grandTotal, int itemCount)? checkedOut,
    TResult? Function(String message, List<BasketLine> lines)? error,
  }) {
    return active?.call(lines, subtotal, totalVat, grandTotal, itemCount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? empty,
    TResult Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult Function(double grandTotal, int itemCount)? checkedOut,
    TResult Function(String message, List<BasketLine> lines)? error,
    required TResult orElse(),
  }) {
    if (active != null) {
      return active(lines, subtotal, totalVat, grandTotal, itemCount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BasketStateEmpty value) empty,
    required TResult Function(BasketStateActive value) active,
    required TResult Function(BasketStateCheckedOut value) checkedOut,
    required TResult Function(BasketStateError value) error,
  }) {
    return active(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BasketStateEmpty value)? empty,
    TResult? Function(BasketStateActive value)? active,
    TResult? Function(BasketStateCheckedOut value)? checkedOut,
    TResult? Function(BasketStateError value)? error,
  }) {
    return active?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BasketStateEmpty value)? empty,
    TResult Function(BasketStateActive value)? active,
    TResult Function(BasketStateCheckedOut value)? checkedOut,
    TResult Function(BasketStateError value)? error,
    required TResult orElse(),
  }) {
    if (active != null) {
      return active(this);
    }
    return orElse();
  }
}

abstract class BasketStateActive implements BasketState {
  const factory BasketStateActive(
      {required final List<BasketLine> lines,
      required final double subtotal,
      required final double totalVat,
      required final double grandTotal,
      required final int itemCount}) = _$BasketStateActiveImpl;

  List<BasketLine> get lines;
  double get subtotal;
  double get totalVat;
  double get grandTotal;
  int get itemCount;

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketStateActiveImplCopyWith<_$BasketStateActiveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BasketStateCheckedOutImplCopyWith<$Res> {
  factory _$$BasketStateCheckedOutImplCopyWith(
          _$BasketStateCheckedOutImpl value,
          $Res Function(_$BasketStateCheckedOutImpl) then) =
      __$$BasketStateCheckedOutImplCopyWithImpl<$Res>;
  @useResult
  $Res call({double grandTotal, int itemCount});
}

/// @nodoc
class __$$BasketStateCheckedOutImplCopyWithImpl<$Res>
    extends _$BasketStateCopyWithImpl<$Res, _$BasketStateCheckedOutImpl>
    implements _$$BasketStateCheckedOutImplCopyWith<$Res> {
  __$$BasketStateCheckedOutImplCopyWithImpl(_$BasketStateCheckedOutImpl _value,
      $Res Function(_$BasketStateCheckedOutImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? grandTotal = null,
    Object? itemCount = null,
  }) {
    return _then(_$BasketStateCheckedOutImpl(
      grandTotal: null == grandTotal
          ? _value.grandTotal
          : grandTotal // ignore: cast_nullable_to_non_nullable
              as double,
      itemCount: null == itemCount
          ? _value.itemCount
          : itemCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$BasketStateCheckedOutImpl implements BasketStateCheckedOut {
  const _$BasketStateCheckedOutImpl(
      {required this.grandTotal, required this.itemCount});

  @override
  final double grandTotal;
  @override
  final int itemCount;

  @override
  String toString() {
    return 'BasketState.checkedOut(grandTotal: $grandTotal, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketStateCheckedOutImpl &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, grandTotal, itemCount);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketStateCheckedOutImplCopyWith<_$BasketStateCheckedOutImpl>
      get copyWith => __$$BasketStateCheckedOutImplCopyWithImpl<
          _$BasketStateCheckedOutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() empty,
    required TResult Function(List<BasketLine> lines, double subtotal,
            double totalVat, double grandTotal, int itemCount)
        active,
    required TResult Function(double grandTotal, int itemCount) checkedOut,
    required TResult Function(String message, List<BasketLine> lines) error,
  }) {
    return checkedOut(grandTotal, itemCount);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? empty,
    TResult? Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult? Function(double grandTotal, int itemCount)? checkedOut,
    TResult? Function(String message, List<BasketLine> lines)? error,
  }) {
    return checkedOut?.call(grandTotal, itemCount);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? empty,
    TResult Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult Function(double grandTotal, int itemCount)? checkedOut,
    TResult Function(String message, List<BasketLine> lines)? error,
    required TResult orElse(),
  }) {
    if (checkedOut != null) {
      return checkedOut(grandTotal, itemCount);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BasketStateEmpty value) empty,
    required TResult Function(BasketStateActive value) active,
    required TResult Function(BasketStateCheckedOut value) checkedOut,
    required TResult Function(BasketStateError value) error,
  }) {
    return checkedOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BasketStateEmpty value)? empty,
    TResult? Function(BasketStateActive value)? active,
    TResult? Function(BasketStateCheckedOut value)? checkedOut,
    TResult? Function(BasketStateError value)? error,
  }) {
    return checkedOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BasketStateEmpty value)? empty,
    TResult Function(BasketStateActive value)? active,
    TResult Function(BasketStateCheckedOut value)? checkedOut,
    TResult Function(BasketStateError value)? error,
    required TResult orElse(),
  }) {
    if (checkedOut != null) {
      return checkedOut(this);
    }
    return orElse();
  }
}

abstract class BasketStateCheckedOut implements BasketState {
  const factory BasketStateCheckedOut(
      {required final double grandTotal,
      required final int itemCount}) = _$BasketStateCheckedOutImpl;

  double get grandTotal;
  int get itemCount;

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketStateCheckedOutImplCopyWith<_$BasketStateCheckedOutImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BasketStateErrorImplCopyWith<$Res> {
  factory _$$BasketStateErrorImplCopyWith(_$BasketStateErrorImpl value,
          $Res Function(_$BasketStateErrorImpl) then) =
      __$$BasketStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, List<BasketLine> lines});
}

/// @nodoc
class __$$BasketStateErrorImplCopyWithImpl<$Res>
    extends _$BasketStateCopyWithImpl<$Res, _$BasketStateErrorImpl>
    implements _$$BasketStateErrorImplCopyWith<$Res> {
  __$$BasketStateErrorImplCopyWithImpl(_$BasketStateErrorImpl _value,
      $Res Function(_$BasketStateErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? lines = null,
  }) {
    return _then(_$BasketStateErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      lines: null == lines
          ? _value._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<BasketLine>,
    ));
  }
}

/// @nodoc

class _$BasketStateErrorImpl implements BasketStateError {
  const _$BasketStateErrorImpl(
      {required this.message, required final List<BasketLine> lines})
      : _lines = lines;

  @override
  final String message;
  final List<BasketLine> _lines;
  @override
  List<BasketLine> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  String toString() {
    return 'BasketState.error(message: $message, lines: $lines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketStateErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_lines));

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketStateErrorImplCopyWith<_$BasketStateErrorImpl> get copyWith =>
      __$$BasketStateErrorImplCopyWithImpl<_$BasketStateErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() empty,
    required TResult Function(List<BasketLine> lines, double subtotal,
            double totalVat, double grandTotal, int itemCount)
        active,
    required TResult Function(double grandTotal, int itemCount) checkedOut,
    required TResult Function(String message, List<BasketLine> lines) error,
  }) {
    return error(message, lines);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? empty,
    TResult? Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult? Function(double grandTotal, int itemCount)? checkedOut,
    TResult? Function(String message, List<BasketLine> lines)? error,
  }) {
    return error?.call(message, lines);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? empty,
    TResult Function(List<BasketLine> lines, double subtotal, double totalVat,
            double grandTotal, int itemCount)?
        active,
    TResult Function(double grandTotal, int itemCount)? checkedOut,
    TResult Function(String message, List<BasketLine> lines)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, lines);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(BasketStateEmpty value) empty,
    required TResult Function(BasketStateActive value) active,
    required TResult Function(BasketStateCheckedOut value) checkedOut,
    required TResult Function(BasketStateError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(BasketStateEmpty value)? empty,
    TResult? Function(BasketStateActive value)? active,
    TResult? Function(BasketStateCheckedOut value)? checkedOut,
    TResult? Function(BasketStateError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(BasketStateEmpty value)? empty,
    TResult Function(BasketStateActive value)? active,
    TResult Function(BasketStateCheckedOut value)? checkedOut,
    TResult Function(BasketStateError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class BasketStateError implements BasketState {
  const factory BasketStateError(
      {required final String message,
      required final List<BasketLine> lines}) = _$BasketStateErrorImpl;

  String get message;
  List<BasketLine> get lines;

  /// Create a copy of BasketState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketStateErrorImplCopyWith<_$BasketStateErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
