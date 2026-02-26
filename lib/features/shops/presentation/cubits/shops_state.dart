import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tech/core/models/result.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';

part 'shops_state.freezed.dart';

enum ShopsSortOption { none, etaAsc, minOrderAsc }

enum ShopsAvailabilityFilter { all, openOnly }

@freezed
abstract class ShopsState with _$ShopsState {
  const factory ShopsState({
    @Default(Result.empty()) Result<List<ShopEntity>> status,
    @Default([]) List<ShopEntity> allShops,
    @Default([]) List<ShopEntity> visibleShops,
    @Default(false) bool isRefreshing,
    @Default('') String searchQuery,
    @Default(ShopsSortOption.none) ShopsSortOption sortOption,
    @Default(ShopsAvailabilityFilter.all)
    ShopsAvailabilityFilter availabilityFilter,
    @Default(ShopsSortOption.none) ShopsSortOption draftSortOption,
    @Default(ShopsAvailabilityFilter.all)
    ShopsAvailabilityFilter draftAvailabilityFilter,
  }) = _ShopsState;
}

extension ShopsStateX on ShopsState {
  bool get hasSearchQuery => searchQuery.trim().isNotEmpty;

  bool get hasActiveFilters {
    return sortOption != ShopsSortOption.none ||
        availabilityFilter != ShopsAvailabilityFilter.all;
  }

  bool get hasActiveControls {
    return hasSearchQuery || hasActiveFilters;
  }

  bool get hasActiveDraftFilters {
    return draftSortOption != ShopsSortOption.none ||
        draftAvailabilityFilter != ShopsAvailabilityFilter.all;
  }

  bool get showNoResults {
    return !status.isLoading &&
        allShops.isNotEmpty &&
        visibleShops.isEmpty &&
        hasActiveControls;
  }

  bool get showApiEmptyState {
    return status.isSuccess && allShops.isEmpty;
  }

  bool get showInitialLoading {
    return status.isLoading && allShops.isEmpty;
  }

  bool get showInitialError {
    return status.isFailure && allShops.isEmpty;
  }
}
