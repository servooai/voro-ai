import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/models/search_result_model.dart';
import 'package:voro_ai/services/mock_search_service.dart';
import 'package:voro_ai/providers/screenshots_provider.dart';

class SearchState {
  final String query;
  final List<SearchResultModel> results;
  final bool isSearching;
  final List<String> recentSearches;

  const SearchState({
    this.query = '',
    this.results = const [],
    this.isSearching = false,
    this.recentSearches = const [],
  });

  SearchState copyWith({
    String? query,
    List<SearchResultModel>? results,
    bool? isSearching,
    List<String>? recentSearches,
  }) {
    return SearchState(
      query: query ?? this.query,
      results: results ?? this.results,
      isSearching: isSearching ?? this.isSearching,
      recentSearches: recentSearches ?? this.recentSearches,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  final MockSearchService _searchService;
  final Ref _ref;

  SearchNotifier(this._searchService, this._ref) : super(const SearchState());

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      state = state.copyWith(
        query: '',
        results: [],
        isSearching: false,
      );
      return;
    }

    state = state.copyWith(query: query, isSearching: true);

    try {
      await Future.delayed(const Duration(milliseconds: 200));
      final screenshots = _ref.read(screenshotsProvider);
      final results = _searchService.search(query, screenshots);
      addRecentSearch(query);
      state = state.copyWith(
        results: results,
        isSearching: false,
      );
    } catch (e) {
      state = state.copyWith(isSearching: false, results: []);
    }
  }

  void clearSearch() {
    state = state.copyWith(query: '', results: [], isSearching: false);
  }

  void addRecentSearch(String query) {
    if (query.trim().isEmpty) return;
    final updated = [
      query,
      ...state.recentSearches.where((s) => s != query),
    ].take(10).toList();
    state = state.copyWith(recentSearches: updated);
  }

  void clearRecentSearches() {
    state = state.copyWith(recentSearches: []);
  }
}

final mockSearchServiceProvider = Provider((ref) => MockSearchService());

final searchProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier(ref.watch(mockSearchServiceProvider), ref);
});

final searchQueryProvider = Provider<String>((ref) {
  return ref.watch(searchProvider).query;
});

final recentSearchesProvider = Provider<List<String>>((ref) {
  return ref.watch(searchProvider).recentSearches;
});




