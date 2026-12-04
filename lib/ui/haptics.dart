import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../game/settings.dart';

/// The moments the phone vibrates. Kept few on purpose: a mistake being
/// shown and a solved level, never on every tap.
enum Buzz { mistake, win }

/// Makes the phone vibrate. Tests use [NoHaptics]; `main` installs
/// [SystemHaptics].
abstract interface class Haptics {
  void buzz(Buzz buzz);
}

/// Does nothing (tests, and the default).
class NoHaptics implements Haptics {
  const NoHaptics();

  @override
  void buzz(Buzz buzz) {}
}

/// The system's haptic feedback (Android vibrator; nothing on Windows).
class SystemHaptics implements Haptics {
  const SystemHaptics();

  @override
  void buzz(Buzz buzz) {
    // Fire and forget: a missing vibrator must never break the game.
    () async {
      try {
        switch (buzz) {
          case Buzz.mistake:
            await HapticFeedback.mediumImpact();
          case Buzz.win:
            // Two firm taps, a small celebration.
            await HapticFeedback.heavyImpact();
            await Future<void>.delayed(const Duration(milliseconds: 140));
            await HapticFeedback.heavyImpact();
        }
      } on Object {
        // Ignore: no vibrator or not supported here.
      }
    }();
  }
}

/// The active haptics.
final hapticsProvider = Provider<Haptics>((ref) => const NoHaptics());

/// Vibrates for [buzz] if the player left vibration on in the settings.
void buzz(WidgetRef ref, Buzz buzz) {
  if (!ref.read(settingsProvider).vibration) return;
  ref.read(hapticsProvider).buzz(buzz);
}
