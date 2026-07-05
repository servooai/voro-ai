import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voro_ai/models/document_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class VaultState {
  final bool isLocked;
  final List<DocumentModel> documents;
  final DocumentModel? selectedDocument;

  const VaultState({
    this.isLocked = true,
    this.documents = const [],
    this.selectedDocument,
  });

  VaultState copyWith({
    bool? isLocked,
    List<DocumentModel>? documents,
    DocumentModel? selectedDocument,
  }) {
    return VaultState(
      isLocked: isLocked ?? this.isLocked,
      documents: documents ?? this.documents,
      selectedDocument: selectedDocument ?? this.selectedDocument,
    );
  }
}

class VaultNotifier extends StateNotifier<VaultState> {
  final MockDataService _dataService;
  static const String _defaultPin = '1234';

  VaultNotifier(this._dataService) : super(const VaultState());

  bool unlock(String pin) {
    if (pin == _defaultPin) {
      state = state.copyWith(isLocked: false);
      loadDocuments();
      return true;
    }
    return false;
  }

  void lock() {
    state = state.copyWith(isLocked: true, selectedDocument: null);
  }

  Future<void> loadDocuments() async {
    final documents = await _dataService.getDocuments();
    state = state.copyWith(documents: documents);
  }

  void addDocument(DocumentModel doc) {
    state = state.copyWith(documents: [...state.documents, doc]);
  }

  void removeDocument(String id) {
    state = state.copyWith(
      documents: state.documents.where((d) => d.id != id).toList(),
    );
  }

  void selectDocument(DocumentModel? doc) {
    state = state.copyWith(selectedDocument: doc);
  }
}

final vaultProvider = StateNotifierProvider<VaultNotifier, VaultState>((ref) {
  return VaultNotifier(MockDataService());
});




