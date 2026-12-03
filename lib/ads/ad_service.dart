import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shows ads. The game decides *when* (see `game/ads.dart`); a service only
/// shows them, so the game can run without ads on Windows and in tests.
abstract class AdService {
  /// Whether ads can be shown on this device at all (false on Windows).
  bool get available;

  /// Asks for consent where the law requires it (Google's consent form),
  /// then starts the ad SDK and loads the first ads. Safe to call once at
  /// start-up without waiting for it.
  Future<void> init();

  /// Shows a rewarded ad. Completes with `true` only when the player
  /// watched it to the end (the reward was earned); `false` when no ad
  /// could be loaded or it was closed early.
  Future<bool> showRewarded();

  /// Shows a full-screen ad if one is ready; completes when it is closed
  /// (at once when there is none).
  Future<void> showInterstitial();

  /// Whether the player must be able to change their ad consent (shown as
  /// "Gizlilik seçenekleri" in the settings).
  bool get privacyOptionsRequired;

  /// Opens Google's consent form again.
  Future<void> showPrivacyOptions();
}

/// No ads: Windows, tests, and any platform the ad SDK does not support.
class NoAdService implements AdService {
  const NoAdService();

  @override
  bool get available => false;

  @override
  Future<void> init() async {}

  @override
  Future<bool> showRewarded() async => false;

  @override
  Future<void> showInterstitial() async {}

  @override
  bool get privacyOptionsRequired => false;

  @override
  Future<void> showPrivacyOptions() async {}
}

/// The ad service in use. `main` sets the AdMob one on Android.
final adServiceProvider = Provider<AdService>((ref) => const NoAdService());
