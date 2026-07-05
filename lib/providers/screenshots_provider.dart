import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/screenshot_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class ScreenshotsNotifier extends StateNotifier<List<ScreenshotModel>> {
  final MockDataService _dataService;

  ScreenshotsNotifier(this._dataService) : super([]);

  Future<void> loadScreenshots() async {
    final screenshots = await _dataService.getScreenshots();
    state = screenshots;
  }

  void toggleFavorite(String id) {
    state = [
      for (final s in state)
        if (s.id == id) s.copyWith(isFavorite: !s.isFavorite) else s,
    ];
  }

  void deleteScreenshot(String id) {
    state = state.where((s) => s.id != id).toList();
  }

  List<ScreenshotModel> getByCategory(ScreenshotCategory category) {
    return state.where((s) => s.category == category).toList();
  }

  List<ScreenshotModel> getRecent({int limit = 10}) {
    final sorted = [...state]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }
}

final mockDataServiceProvider = Provider((ref) => MockDataService());

final screenshotsProvider =
    StateNotifierProvider<ScreenshotsNotifier, List<ScreenshotModel>>((ref) {
  final notifier = ScreenshotsNotifier(ref.watch(mockDataServiceProvider));
  notifier.loadScreenshots();
  return notifier;
});




