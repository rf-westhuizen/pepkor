import 'package:freezed_annotation/freezed_annotation.dart';

part 'basket_state.freezed.dart';

/// A single line in the basket - one clothing item.
@freezed
abstract class BasketLine with _$BasketLine {
  const factory BasketLine({
    required String sku,
    required String name,
    required String size,
    required String colour,
    required double unitPrice,
    required double vatRate,
    required int quantity,
  }) = _BasketLine;
}

/// Derived totals on a [BasketLine].
extension BasketLineX on BasketLine {
  double get lineTotal => unitPrice * quantity;
  double get lineVat => lineTotal * vatRate;
  double get lineTotalInclVat => lineTotal + lineVat;
}

/// The basket's current state.
@freezed
abstract class BasketState with _$BasketState {
  /// No items scanned yet.
  const factory BasketState.empty() = BasketStateEmpty;

  /// One or more items in the basket.
  const factory BasketState.active({
    required List<BasketLine> lines,
    required double subtotal,
    required double totalVat,
    required double grandTotal,
    required int itemCount,
  }) = BasketStateActive;

  /// Transaction submitted successfully.
  const factory BasketState.checkedOut({
    required double grandTotal,
    required int itemCount,
  }) = BasketStateCheckedOut;

  /// Transient error - e.g. "SKU not found".
  const factory BasketState.error({
    required String message,
    required List<BasketLine> lines,
  }) = BasketStateError;
}
