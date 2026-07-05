import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/collection_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class CollectionsNotifier extends StateNotifier<List<CollectionModel>> {
  final MockDataService _dataService;

  CollectionsNotifier(this._dataService) : super([]);

  Future<void> loadCollections() async {
    final collections = await _dataService.getCollections();
    state = collections;
  }

  void createCollection(String name, IconData icon, Color color) {
    final newCollection = CollectionModel(
      id: 'col_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      icon: icon,
      color: color,
      type: CollectionType.custom,
      createdAt: DateTime.now(),
    );
    state = [...state, newCollection];
  }

  void deleteCollection(String id) {
    state = state.where((c) => c.id != id).toList();
  }

  void addToCollection(String collectionId, String screenshotId) {
    state = [
      for (final c in state)
        if (c.id == collectionId)
          c.copyWith(
            items: [...c.items, screenshotId],
          )
        else
          c,
    ];
  }
}

final collectionsProvider =
    StateNotifierProvider<CollectionsNotifier, List<CollectionModel>>((ref) {
  final notifier = CollectionsNotifier(MockDataService());
  notifier.loadCollections();
  return notifier;
});




