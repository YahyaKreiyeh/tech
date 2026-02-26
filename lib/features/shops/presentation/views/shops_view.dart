import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/core/models/result.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';
import 'package:tech/features/shops/presentation/cubits/shops_cubit.dart';
import 'package:tech/features/shops/presentation/cubits/shops_state.dart';
import 'package:tech/features/shops/presentation/widgets/shop_card.dart';

class ShopsView extends StatelessWidget {
  const ShopsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: _ShopsSearchAppBar(),
      body: SafeArea(child: _ShopsBody()),
    );
  }
}

class _ShopsSearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const _ShopsSearchAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  State<_ShopsSearchAppBar> createState() => _ShopsSearchAppBarState();
}

class _ShopsSearchAppBarState extends State<_ShopsSearchAppBar> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<ShopsCubit>().state.searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _syncQuery(String query) {
    if (_searchController.text == query) {
      return;
    }

    _searchController.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopsCubit>();
    final viewState = context.select((ShopsCubit cubit) {
      final state = cubit.state;
      return (
        searchQuery: state.searchQuery,
        hasActiveFilters: state.hasActiveFilters,
        activeFiltersCount: _activeFiltersCount(state),
      );
    });
    _syncQuery(viewState.searchQuery);
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(16);

    return AppBar(
      toolbarHeight: widget.preferredSize.height,
      titleSpacing: 16,
      title: TextFormField(
        controller: _searchController,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: AppStrings.searchHint,
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: viewState.searchQuery.isNotEmpty
              ? IconButton(
                  tooltip: AppStrings.clear,
                  onPressed: cubit.clearSearch,
                  icon: const Icon(Icons.close_rounded),
                )
              : null,
          isDense: true,
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: theme.colorScheme.primary),
          ),
        ),
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
        onChanged: cubit.onSearchChanged,
      ),
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 12),
          child: _FilterButton(
            hasActiveFilters: viewState.hasActiveFilters,
            activeFiltersCount: viewState.activeFiltersCount,
            onPressed: () => _openFiltersDialog(context, cubit),
          ),
        ),
      ],
    );
  }

  Future<void> _openFiltersDialog(BuildContext context, ShopsCubit cubit) {
    cubit.initializeDraftControls();
    return showDialog<void>(
      context: context,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const _ShopsFiltersDialog()),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final bool hasActiveFilters;
  final int activeFiltersCount;
  final VoidCallback onPressed;

  const _FilterButton({
    required this.hasActiveFilters,
    required this.activeFiltersCount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Badge.count(
      count: activeFiltersCount,
      isLabelVisible: activeFiltersCount > 0,
      child: Material(
        color: hasActiveFilters
            ? theme.colorScheme.secondaryContainer
            : theme.colorScheme.surfaceContainerHighest,
        shape: const CircleBorder(),
        child: IconButton(
          tooltip: AppStrings.filtersLabel,
          onPressed: onPressed,
          icon: const Icon(Icons.tune_rounded),
        ),
      ),
    );
  }
}

class _ShopsFiltersDialog extends StatelessWidget {
  const _ShopsFiltersDialog();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopsCubit>();
    final dialogState = context.select((ShopsCubit cubit) {
      final state = cubit.state;
      return (
        draftSortOption: state.draftSortOption,
        draftAvailabilityFilter: state.draftAvailabilityFilter,
        hasActiveDraftFilters: state.hasActiveDraftFilters,
      );
    });
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text(AppStrings.filterAndSortTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.sortBy, style: theme.textTheme.titleSmall),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text(AppStrings.sortNone),
                  selected: dialogState.draftSortOption == ShopsSortOption.none,
                  onSelected: (_) => cubit.setDraftSort(ShopsSortOption.none),
                ),
                ChoiceChip(
                  label: const Text(AppStrings.sortEta),
                  selected:
                      dialogState.draftSortOption == ShopsSortOption.etaAsc,
                  onSelected: (_) => cubit.setDraftSort(ShopsSortOption.etaAsc),
                ),
                ChoiceChip(
                  label: const Text(AppStrings.sortMinimumOrder),
                  selected:
                      dialogState.draftSortOption ==
                      ShopsSortOption.minOrderAsc,
                  onSelected: (_) =>
                      cubit.setDraftSort(ShopsSortOption.minOrderAsc),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              AppStrings.availabilityLabel,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            SegmentedButton<ShopsAvailabilityFilter>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(
                  value: ShopsAvailabilityFilter.all,
                  label: Text(AppStrings.filterAll),
                ),
                ButtonSegment(
                  value: ShopsAvailabilityFilter.openOnly,
                  label: Text(AppStrings.filterOpenOnly),
                ),
              ],
              selected: {dialogState.draftAvailabilityFilter},
              onSelectionChanged: (values) {
                cubit.setDraftAvailabilityFilter(values.first);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: dialogState.hasActiveDraftFilters
              ? cubit.clearDraftControls
              : null,
          child: const Text(AppStrings.clear),
        ),
        FilledButton(
          onPressed: () {
            cubit.applyDraftControls();
            Navigator.of(context).pop();
          },
          child: const Text(AppStrings.apply),
        ),
      ],
    );
  }
}

int _activeFiltersCount(ShopsState state) {
  var count = 0;

  if (state.sortOption != ShopsSortOption.none) {
    count += 1;
  }

  if (state.availabilityFilter != ShopsAvailabilityFilter.all) {
    count += 1;
  }

  return count;
}

class _ShopsBody extends StatelessWidget {
  const _ShopsBody();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopsCubit>();
    final viewState = context.select((ShopsCubit cubit) {
      final state = cubit.state;
      return (
        showInitialLoading: state.showInitialLoading,
        showInitialError: state.showInitialError,
        showApiEmptyState: state.showApiEmptyState,
        showNoResults: state.showNoResults,
        isRefreshing: state.isRefreshing,
        failureMessage: state.status.failureMessage,
        visibleShops: state.visibleShops,
      );
    });

    if (viewState.showInitialLoading) {
      return const _ShopsLoadingList();
    }

    if (viewState.showInitialError) {
      return _CenteredState(
        title: viewState.failureMessage,
        actionLabel: AppStrings.retry,
        onPressed: cubit.loadShops,
      );
    }

    if (viewState.showApiEmptyState) {
      return const _CenteredState(
        title: AppStrings.emptyTitle,
        subtitle: AppStrings.emptySubtitle,
      );
    }

    if (viewState.showNoResults) {
      return _CenteredState(
        title: AppStrings.noResultsTitle,
        subtitle: AppStrings.noResultsSubtitle,
        actionLabel: AppStrings.clear,
        onPressed: cubit.clearAll,
      );
    }

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: cubit.loadShops,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: viewState.visibleShops.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final ShopEntity shop = viewState.visibleShops[index];
              return ShopCard(shop: shop);
            },
          ),
        ),
        if (viewState.isRefreshing)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(minHeight: 2),
          ),
      ],
    );
  }
}

class _CenteredState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onPressed;

  const _CenteredState({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            if (actionLabel != null && onPressed != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(onPressed: onPressed, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ShopsLoadingList extends StatelessWidget {
  const _ShopsLoadingList();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => const _ShopShimmerCard(),
    );
  }
}

class _ShopShimmerCard extends StatelessWidget {
  const _ShopShimmerCard();

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.grey.shade300;
    final highlightColor = Colors.grey.shade100;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 160, color: Colors.white),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 16, width: 160, color: Colors.white),
                  const SizedBox(height: 8),
                  Container(
                    height: 14,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 6),
                  Container(height: 14, width: 220, color: Colors.white),
                  const SizedBox(height: 10),
                  Container(height: 12, width: 130, color: Colors.white),
                  const SizedBox(height: 6),
                  Container(height: 12, width: 160, color: Colors.white),
                  const SizedBox(height: 6),
                  Container(height: 12, width: 200, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
