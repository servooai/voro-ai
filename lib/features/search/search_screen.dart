import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/providers/search_provider.dart';
import 'package:voro_ai/features/search/widgets/search_results_grid.dart';
import 'package:voro_ai/features/search/widgets/search_suggestions.dart';
import 'package:voro_ai/features/search/widgets/search_filters.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  String _selectedFilter = 'All';

  static const List<String> _suggestions = [
    'Nike shoes from Instagram',
    'Electricity bill from April',
    'Passport',
    'Amazon order',
    'WhatsApp screenshot from Ahmed',
    'Starbucks receipt',
    'Flight ticket to Dubai',
    'Laptop warranty',
    'Netflix password',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    ref.read(searchProvider.notifier).search(query);
  }

  void _onSuggestionTap(String suggestion) {
    _searchController.text = suggestion;
    _onSearch(suggestion);
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.paddingL,
                AppDimensions.paddingL,
                AppDimensions.paddingL,
                AppDimensions.paddingS,
              ),
              child: _buildSearchBar(searchState.query),
            )
                .animate()
                .fadeIn(duration: 300.ms)
                .slideY(begin: -0.1, end: 0),

            // Filter Chips
            if (searchState.query.isNotEmpty)
              SearchFilters(
                selectedFilter: _selectedFilter,
                onFilterChanged: (filter) {
                  setState(() {
                    _selectedFilter = filter;
                  });
                },
              )
                  .animate()
                  .fadeIn(duration: 200.ms)
                  .slideY(begin: -0.05, end: 0),

            // Content
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: searchState.query.isEmpty
                    ? _buildIdleContent(searchState)
                    : searchState.isSearching
                        ? _buildLoadingState()
                        : searchState.results.isEmpty
                            ? _buildEmptyResults()
                            : SearchResultsGrid(
                                key: const ValueKey('results'),
                                results: searchState.results,
                              ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(String query) {
    return Container(
      height: AppDimensions.searchBarHeight,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppDimensions.searchBarRadius),
        border: Border.all(
          color: _focusNode.hasFocus ? AppColors.primary : AppColors.border,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: AppDimensions.paddingL),
          Icon(
            Icons.search_rounded,
            color: _focusNode.hasFocus
                ? AppColors.primary
                : AppColors.textInactive,
            size: AppDimensions.iconL,
          ),
          const SizedBox(width: AppDimensions.spacingM),
          Expanded(
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              style: AppTypography.searchInput,
              decoration: InputDecoration(
                hintText: AppStrings.searchPlaceholder,
                hintStyle: AppTypography.searchInput.copyWith(
                  color: AppColors.textInactive,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
              onChanged: _onSearch,
              onSubmitted: _onSearch,
            ),
          ),
          if (query.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                ref.read(searchProvider.notifier).clearSearch();
              },
              child: const Padding(
                padding: EdgeInsets.all(AppDimensions.paddingS),
                child: Icon(
                  Icons.close_rounded,
                  color: AppColors.textInactive,
                  size: AppDimensions.iconM,
                ),
              ),
            ),
          const SizedBox(width: AppDimensions.paddingS),
        ],
      ),
    );
  }

  Widget _buildIdleContent(SearchState searchState) {
    return SingleChildScrollView(
      key: const ValueKey('idle'),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingL,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimensions.spacingL),

          // Recent Searches
          if (searchState.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.recentSearches,
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                GestureDetector(
                  onTap: () =>
                      ref.read(searchProvider.notifier).clearRecentSearches(),
                  child: Text(
                    'Clear',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingM),
            Wrap(
              spacing: AppDimensions.spacingS,
              runSpacing: AppDimensions.spacingS,
              children: searchState.recentSearches
                  .asMap()
                  .entries
                  .map((entry) {
                final index = entry.key;
                final search = entry.value;
                return GestureDetector(
                  onTap: () => _onSuggestionTap(search),
                  child: Chip(
                    label: Text(
                      search,
                      style: AppTypography.labelMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    backgroundColor: AppColors.cardSecondary,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusS,
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 200.ms,
                      delay: (100 + index * 50).ms,
                    )
                    .slideX(begin: 0.05, end: 0);
              }).toList(),
            ),
            const SizedBox(height: AppDimensions.spacingXXL),
          ],

          // Suggestions
          SearchSuggestions(
            suggestions: _suggestions,
            onTap: _onSuggestionTap,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      key: const ValueKey('loading'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.primary.withOpacity(0.7),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingL),
          Text(
            'Searching...',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textInactive,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildEmptyResults() {
    return Center(
      key: const ValueKey('empty'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64,
            color: AppColors.textInactive.withOpacity(0.5),
          ),
          const SizedBox(height: AppDimensions.spacingL),
          Text(
            AppStrings.noResults,
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingS),
          Text(
            AppStrings.noResultsDescription,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textInactive,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1));
  }
}




