import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/core/mixins/cubit_mixin.dart';
import 'package:tech/core/models/api_response_model.dart';
import 'package:tech/core/models/result.dart';
import 'package:tech/core/networking/api_constants.dart';
import 'package:tech/core/networking/api_error_model.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';
import 'package:tech/features/shops/domain/usecases/get_shops_usecase.dart';
import 'package:tech/features/shops/presentation/cubits/shops_state.dart';

class ShopsCubit extends Cubit<ShopsState> with SafeEmitter<ShopsState> {
  static const Duration _searchDebounceDuration = Duration(milliseconds: 350);

  final GetShopsUseCase _getShopsUseCase;
  final bool _validateRuntimeConfig;

  Timer? _searchDebounce;

  ShopsCubit(this._getShopsUseCase, {bool validateRuntimeConfig = true})
    : _validateRuntimeConfig = validateRuntimeConfig,
      super(const ShopsState());

  Future<void> loadShops() async {
    if (state.status.isLoading || state.isRefreshing) return;

    final runtimeConfigError = _validateRuntimeConfig
        ? ApiConstants.runtimeConfigurationError
        : null;

    if (runtimeConfigError != null) {
      safeEmit(
        state.copyWith(
          status: Result.failure(
            error: ApiErrorModel(
              status: 500,
              title: AppStrings.configurationError,
              description: AppStrings.configurationErrorDescription,
            ),
          ),
          allShops: const [],
          visibleShops: const [],
          isRefreshing: false,
        ),
      );
      return;
    }

    final hasCurrentData = state.allShops.isNotEmpty;
    if (hasCurrentData) {
      safeEmit(state.copyWith(isRefreshing: true));
    } else {
      safeEmit(
        state.copyWith(
          status: const Result.loading(),
          allShops: const [],
          visibleShops: const [],
          isRefreshing: false,
        ),
      );
    }

    final response = await _getShopsUseCase();

    response.when(
      success: (shops) {
        final nextState = state.copyWith(
          status: Result.success(data: shops),
          allShops: shops,
          isRefreshing: false,
        );
        _applyControls(baseState: nextState);
      },
      failure: (apiErrorModel) {
        if (hasCurrentData) {
          safeEmit(state.copyWith(isRefreshing: false));
          return;
        }

        safeEmit(
          state.copyWith(
            status: Result.failure(error: apiErrorModel),
            allShops: const [],
            visibleShops: const [],
            isRefreshing: false,
          ),
        );
      },
    );
  }

  void onSearchChanged(String query) {
    if (state.searchQuery != query) {
      safeEmit(state.copyWith(searchQuery: query));
    }

    _searchDebounce?.cancel();
    _searchDebounce = Timer(_searchDebounceDuration, _applyControls);
  }

  void setSort(ShopsSortOption option) {
    setControls(sortOption: option);
  }

  void setAvailabilityFilter(ShopsAvailabilityFilter filter) {
    setControls(availabilityFilter: filter);
  }

  void initializeDraftControls() {
    safeEmit(
      state.copyWith(
        draftSortOption: state.sortOption,
        draftAvailabilityFilter: state.availabilityFilter,
      ),
    );
  }

  void setDraftSort(ShopsSortOption option) {
    if (state.draftSortOption == option) return;
    safeEmit(state.copyWith(draftSortOption: option));
  }

  void setDraftAvailabilityFilter(ShopsAvailabilityFilter filter) {
    if (state.draftAvailabilityFilter == filter) return;
    safeEmit(state.copyWith(draftAvailabilityFilter: filter));
  }

  void clearDraftControls() {
    safeEmit(
      state.copyWith(
        draftSortOption: ShopsSortOption.none,
        draftAvailabilityFilter: ShopsAvailabilityFilter.all,
      ),
    );
  }

  void applyDraftControls() {
    setControls(
      sortOption: state.draftSortOption,
      availabilityFilter: state.draftAvailabilityFilter,
    );
  }

  void setControls({
    ShopsSortOption? sortOption,
    ShopsAvailabilityFilter? availabilityFilter,
  }) {
    final nextSortOption = sortOption ?? state.sortOption;
    final nextAvailabilityFilter =
        availabilityFilter ?? state.availabilityFilter;
    final nextState = state.copyWith(
      sortOption: nextSortOption,
      availabilityFilter: nextAvailabilityFilter,
      draftSortOption: nextSortOption,
      draftAvailabilityFilter: nextAvailabilityFilter,
    );
    _applyControls(baseState: nextState);
  }

  void clearControls() {
    _searchDebounce?.cancel();
    setControls(
      sortOption: ShopsSortOption.none,
      availabilityFilter: ShopsAvailabilityFilter.all,
    );
  }

  void clearSearch() {
    _searchDebounce?.cancel();
    final nextState = state.copyWith(searchQuery: '');
    _applyControls(baseState: nextState);
  }

  void clearAll() {
    _searchDebounce?.cancel();
    final nextState = state.copyWith(
      searchQuery: '',
      sortOption: ShopsSortOption.none,
      availabilityFilter: ShopsAvailabilityFilter.all,
      draftSortOption: ShopsSortOption.none,
      draftAvailabilityFilter: ShopsAvailabilityFilter.all,
    );
    _applyControls(baseState: nextState);
  }

  void _applyControls({ShopsState? baseState}) {
    final currentState = baseState ?? state;
    final query = currentState.searchQuery.trim().toLowerCase();
    final originalOrderIndex = <String, int>{
      for (var index = 0; index < currentState.allShops.length; index += 1)
        currentState.allShops[index].id: index,
    };

    var computedList = currentState.allShops.where((shop) {
      if (currentState.availabilityFilter == ShopsAvailabilityFilter.openOnly) {
        return shop.isOpen;
      }
      return true;
    }).toList();

    if (query.isNotEmpty) {
      computedList = computedList.where((shop) {
        final nameMatch = shop.name.toLowerCase().contains(query);
        final descriptionMatch = shop.description.toLowerCase().contains(query);
        return nameMatch || descriptionMatch;
      }).toList();
    }

    if (currentState.sortOption == ShopsSortOption.etaAsc) {
      computedList.sort((a, b) {
        final etaComparison = a.etaMinutes.compareTo(b.etaMinutes);
        if (etaComparison != 0) return etaComparison;
        return _compareByOriginalOrder(a, b, originalOrderIndex);
      });
    } else if (currentState.sortOption == ShopsSortOption.minOrderAsc) {
      computedList.sort((a, b) {
        final minOrderComparison = a.minimumOrderAmount.compareTo(
          b.minimumOrderAmount,
        );
        if (minOrderComparison != 0) return minOrderComparison;
        return _compareByOriginalOrder(a, b, originalOrderIndex);
      });
    }

    safeEmit(currentState.copyWith(visibleShops: computedList));
  }

  int _compareByOriginalOrder(
    ShopEntity first,
    ShopEntity second,
    Map<String, int> sourceIndex,
  ) {
    final firstIndex = sourceIndex[first.id] ?? 2147483647;
    final secondIndex = sourceIndex[second.id] ?? 2147483647;
    return firstIndex.compareTo(secondIndex);
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
