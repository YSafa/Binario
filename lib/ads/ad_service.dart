import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shows ads. The game decides *when* (see `game/ads.dart`); a service only
/// shows them, so the game can run without ads on Windows and in tests.
abstract class AdService {
  /// Whether ads can be shown on this device at all (false on Windows).
  bool get available;

  /// Asks for consent where the law requires it (Google's consent form),
  /// then starts the ad SDK. No ad is requested yet: ads are only asked for
  /// when they are about to be shown (an ad loaded and never shown lowers
  /// the app's show rate with the ad networks). Safe to call once at
  /// start-up without waiting for it.
  Future<void> init();

  /// Loads a rewarded ad (at the player's tap) and shows it. Completes with
  /// `true` only when the player watched it to the end (the reward was
  /// earned); `false` when no ad could be loaded or it was closed early.
  Future<bool> showRewarded();

  /// Starts loading a full-screen ad because one is due when the player
  /// leaves the win screen (see `AdsController.interstitialDue`). Does
  /// nothing when one is loaded already.
  void prepareInterstitial();

  /// Shows the full-screen ad loaded by [prepareInterstitial]; completes when
  /// it is closed (at once when none is ready: that time there is no ad).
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
  void prepareInterstitial() {}

  @override
  Future<void> showInterstitial() async {}

  @override
  bool get privacyOptionsRequired => false;

  @override
  Future<void> showPrivacyOptions() async {}
}

/// The ad service in use. `main` sets the AdMob one on Android.
final adServiceProvider = Provider<AdService>((ref) => const NoAdService());
