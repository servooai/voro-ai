import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsState {
  final bool notificationsEnabled;
  final bool cloudSyncEnabled;
  final bool biometricEnabled;
  final bool autoCategorizationEnabled;
  final String language;

  const SettingsState({
    this.notificationsEnabled = true,
    this.cloudSyncEnabled = false,
    this.biometricEnabled = false,
    this.autoCategorizationEnabled = true,
    this.language = 'English',
  });

  SettingsState copyWith({
    bool? notificationsEnabled,
    bool? cloudSyncEnabled,
    bool? biometricEnabled,
    bool? autoCategorizationEnabled,
    String? language,
  }) {
    return SettingsState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      cloudSyncEnabled: cloudSyncEnabled ?? this.cloudSyncEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      autoCategorizationEnabled:
          autoCategorizationEnabled ?? this.autoCategorizationEnabled,
      language: language ?? this.language,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier() : super(const SettingsState());

  void toggleNotifications() {
    state = state.copyWith(notificationsEnabled: !state.notificationsEnabled);
  }

  void toggleCloudSync() {
    state = state.copyWith(cloudSyncEnabled: !state.cloudSyncEnabled);
  }

  void toggleBiometric() {
    state = state.copyWith(biometricEnabled: !state.biometricEnabled);
  }

  void toggleAutoCategorization() {
    state = state.copyWith(
      autoCategorizationEnabled: !state.autoCategorizationEnabled,
    );
  }

  void setLanguage(String language) {
    state = state.copyWith(language: language);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});




