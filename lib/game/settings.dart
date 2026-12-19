import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';

export '../storage/game_storage.dart' show AppSettings;

/// The player's preferences (theme, sound), loaded from and saved to storage.
final settingsProvider = NotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);

/// Updates and persists [AppSettings].
class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.read(storageProvider).loadSettings();

  /// Switches between the dark and the light theme.
  void setDarkMode(bool dark) => _save(state.copyWith(darkMode: dark));

  /// Sets the sound effect volume (0-100).
  void setSfxVolume(int volume) =>
      _save(state.copyWith(sfxVolume: volume.clamp(0, 100)));

  /// Turns vibration on or off.
  void setVibration(bool on) => _save(state.copyWith(vibration: on));

  /// Picks the game's language by code, or `null` for the phone's language.
  void setLanguage(String? code) => _save(state.withLanguage(code));

  /// Turns the daily puzzle reminder on or off (see `game/reminders.dart`).
  void setDailyReminder(bool on) => _save(state.withDailyReminder(on));

  /// Remembers that the challenge level was explained once.
  void markChallengeSeen() {
    if (!state.challengeSeen) _save(state.copyWith(challengeSeen: true));
  }

  /// Remembers that the tutorial was finished or skipped.
  void markTutorialDone() {
    if (!state.tutorialDone) _save(state.copyWith(tutorialDone: true));
  }

  void _save(AppSettings settings) {
    state = settings;
    ref.read(storageProvider).saveSettings(settings);
  }
}
