import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../domain/basket_state.dart';
import '../domain/item_service.dart';
import '../providers/basket_providers.dart';
import '../../payment/providers/payment_providers.dart';

/// Manages the basket state — scan items, update quantities, checkout.
///
/// Depends on [ItemService] (the interface), not on a concrete
/// DAO or API client. The provider decides which implementation
/// runs based on the [useWindowsApi] flag — the ViewModel doesn't
/// know or care where the data comes from.
class BasketViewModel extends Notifier<BasketState> {
  late final ItemService _itemService;
  static const _uuid = Uuid();

  /// Working copy of basket lines — mutated then snapshot into state.
  final List<BasketLine> _lines = [];

  @override
  BasketState build() {
    // Resolve the interface — could be local SQLite or Windows API.
    _itemService = ref.watch(itemServiceProvider);
    return const BasketState.empty();
  }

  /// Look up a clothing item by SKU and add it to the basket.
  ///
  /// The [ItemService] returns a ready-made [BasketLine] or null.
  /// The ViewModel doesn't know if that came from SQLite or HTTP.
  Future<void> addItem(String sku) async {
    final line = await _itemService.lookupSku(sku);

    if (line == null) {
      state = BasketState.error(
        message: 'SKU "$sku" not found.',
        lines: List.unmodifiable(_lines),
      );
      return;
    }

    // Check if this SKU is already in the basket.
    final existingIndex = _lines.indexWhere((l) => l.sku == sku);

    if (existingIndex >= 0) {
      // Increment quantity on existing line.
      final existing = _lines[existingIndex];
      _lines[existingIndex] = existing.copyWith(
        quantity: existing.quantity + 1,
      );
    } else {
      // Add new line.
      _lines.add(line);
    }

    _emitActive();
  }

  void removeLine(int index) {
    if (index < 0 || index >= _lines.length) return;
    _lines.removeAt(index);

    if (_lines.isEmpty) {
      state = const BasketState.empty();
    } else {
      _emitActive();
    }
  }

  void clearBasket() {
    _lines.clear();
    state = const BasketState.empty();
  }

  Future<void> checkout({required String cashierId}) async {
    if (_lines.isEmpty) return;

    final totals = _calculateTotals();
    final transactionId =
        '$cashierId-${DateTime.now().millisecondsSinceEpoch}-${_uuid.v4()}';

    try {
      final result = await ref.read(listenerServiceProvider).performSale(
            transactionId: transactionId,
            amount: totals.$3,
          );

      final approved = (result['rspCode']?.toString() ?? '') == '000';
      if (!approved) {
        state = BasketState.error(
          message:
              result['rspDescription']?.toString() ?? 'Payment was declined.',
          lines: List.unmodifiable(_lines),
        );
        return;
      }

      _lines.clear();
      state = BasketState.checkedOut(
        grandTotal: totals.$3,
        itemCount: totals.$4,
      );
    } catch (e) {
      state = BasketState.error(
        message: 'Checkout failed: $e',
        lines: List.unmodifiable(_lines),
      );
    }
  }

  void newTransaction() {
    _lines.clear();
    state = const BasketState.empty();
  }

  void _emitActive() {
    final totals = _calculateTotals();
    state = BasketState.active(
      lines: List.unmodifiable(_lines),
      subtotal: totals.$1,
      totalVat: totals.$2,
      grandTotal: totals.$3,
      itemCount: totals.$4,
    );
  }

  (double, double, double, int) _calculateTotals() {
    double subtotal = 0;
    double totalVat = 0;
    int itemCount = 0;

    for (final line in _lines) {
      subtotal += line.lineTotal;
      totalVat += line.lineVat;
      itemCount += line.quantity;
    }

    return (subtotal, totalVat, subtotal + totalVat, itemCount);
  }
}
