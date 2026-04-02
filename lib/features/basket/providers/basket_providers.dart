import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/configuration/app_config.dart';
import '../../../core/configuration/providers/app_configuration_providers.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/daos/items_dao.dart';
import '../data/services/local_item_service.dart';
import '../data/services/windows_item_service.dart';
import '../domain/basket_state.dart';
import '../domain/item_service.dart';
import '../presentation/basket_view_model.dart';

final itemsDaoProvider = Provider<ItemsDao>((ref) {
  return ItemsDao(ref.watch(localDbProvider));
});

/// Uses the same app-wide backend mode selected during bootstrap.
final itemServiceProvider = Provider<ItemService>((ref) {
  final backendMode = ref.watch(appConfigProvider).backendMode;

  switch (backendMode) {
    case BackendMode.online:
      return WindowsItemService(ref.watch(apiClientProvider));
    case BackendMode.offline:
      return LocalItemService(ref.watch(itemsDaoProvider));
  }
});

final basketViewModelProvider =
    NotifierProvider<BasketViewModel, BasketState>(BasketViewModel.new);

