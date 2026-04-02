import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_providers.dart';
import '../data/daos/items_dao.dart';
import '../data/services/local_item_service.dart';
import '../data/services/windows_item_service.dart';
import '../domain/basket_state.dart';
import '../domain/item_service.dart';
import '../presentation/basket_view_model.dart';

// ── Tier 1: DAO (only needed for local mode) ────────────────────

final itemsDaoProvider = Provider<ItemsDao>((ref) {
  return ItemsDao(ref.watch(localDbProvider));
});

// ── Tier 2: Item Service (swappable — same pattern as auth) ─────

/// Provides the active [ItemService] implementation.
///
/// When [useWindowsApi] is true  → WindowsItemService (HTTP)
/// When [useWindowsApi] is false → LocalItemService (SQLite)
///
/// The ViewModel depends on this provider — never on a
/// concrete service or DAO directly.
final itemServiceProvider = Provider<ItemService>((ref) {
  if (useWindowsApi) {
    return WindowsItemService(ref.watch(apiClientProvider));
  }
  return LocalItemService(ref.watch(itemsDaoProvider));
});

// ── Tier 3: ViewModel ───────────────────────────────────────────

final basketViewModelProvider =
    NotifierProvider<BasketViewModel, BasketState>(BasketViewModel.new);
