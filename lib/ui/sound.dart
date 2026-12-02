import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../game/settings.dart';

/// The game's sound effects (files in `assets/sounds/`).
enum Sfx { move, error, win, click }

/// Plays sound effects. Tests use the silent default; `main` installs
/// [AudioPlayersSound].
abstract interface class SoundPlayer {
  /// Plays [sfx] at [volume] (0-1).
  void play(Sfx sfx, double volume);
}

/// Plays nothing.
class SilentSound implements SoundPlayer {
  const SilentSound();

  @override
  void play(Sfx sfx, double volume) {}
}

/// Plays effects with `audioplayers`, one reusable player per effect.
class AudioPlayersSound implements SoundPlayer {
  final Map<Sfx, AudioPlayer> _players = {};

  @override
  void play(Sfx sfx, double volume) {
    if (volume <= 0) return;
    final player = _players.putIfAbsent(sfx, () {
      final p = AudioPlayer(playerId: 'sfx-${sfx.name}');
      p.setReleaseMode(ReleaseMode.stop);
      return p;
    });
    // Fire and forget: a failed sound must never break the game.
    () async {
      try {
        await player.stop();
        await player.setVolume(volume);
        await player.play(AssetSource('sounds/${sfx.name}.wav'));
      } on Object {
        // Ignore audio errors (no device, unsupported platform...).
      }
    }();
  }
}

/// The active sound player.
final soundPlayerProvider = Provider<SoundPlayer>((ref) => const SilentSound());

/// Plays [sfx] at the volume chosen in the settings.
void playSfx(WidgetRef ref, Sfx sfx) {
  final volume = ref.read(settingsProvider).sfxVolume / 100;
  ref.read(soundPlayerProvider).play(sfx, volume);
}
