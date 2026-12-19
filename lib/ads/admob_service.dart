import 'dart:async';

import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_service.dart';

/// AdMob ad unit ids: the app's own ones (AdMob console, app
/// "Celestial Grid: Stars & Moons") in release builds, Google's public
/// **test** ids (always test ads, safe to click) in debug builds. The app id
/// follows the same split in android/app/build.gradle.kts.
abstract final class AdIds {
  static const rewarded = kReleaseMode
      ? 'ca-app-pub-XXXXXXXXXXXXXXXX'
      : 'ca-app-pub-3940256099942544/5224354917';
  static const interstitial = kReleaseMode
      ? 'ca-app-pub-XXXXXXXXXXXXXXXX'
      : 'ca-app-pub-3940256099942544/1033173712';

  /// Phones that get test ads even from the real ids, so the developer can
  /// try the release build without clicking real ads. The id is printed by
  /// the ads SDK in logcat ("Use RequestConfiguration...setTestDeviceIds").
  static const testDevices = <String>[];
}

/// [AdService] backed by Google AdMob (Android).
///
/// At start-up it asks Google's consent SDK (UMP) whether a consent form is
/// needed (EEA / UK players) and shows it, and only starts the ad SDK when
/// ads may be requested. Ads are requested only when they are about to be
/// shown: a rewarded ad when the player taps "watch", a full-screen ad when
/// the win screen opens and one is due. Nothing is kept loaded in advance.
class AdMobService implements AdService {
  RewardedAd? _rewarded;
  InterstitialAd? _interstitial;
  bool _loadingInterstitial = false;
  bool _started = false;
  bool _privacyOptionsRequired = false;

  /// How long [showRewarded] waits for an ad that was not loaded yet.
  static const _loadTimeout = Duration(seconds: 8);

  @override
  bool get available => true;

  @override
  bool get privacyOptionsRequired => _privacyOptionsRequired;

  @override
  Future<void> init() async {
    final consent = ConsentInformation.instance;
    final updated = Completer<void>();
    consent.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () => ConsentForm.loadAndShowConsentFormIfRequired(
        (_) => updated.complete(),
      ),
      // Without an answer (e.g. offline) earlier consent still applies.
      (_) => updated.complete(),
    );
    await updated.future;
    _privacyOptionsRequired =
        await consent.getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
    if (!await consent.canRequestAds()) return;
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(testDeviceIds: AdIds.testDevices),
    );
    await MobileAds.instance.initialize();
    _started = true;
  }

  void _loadRewarded({Completer<RewardedAd?>? waiting}) {
    if (!_started) {
      waiting?.complete(null);
      return;
    }
    RewardedAd.load(
      adUnitId: AdIds.rewarded,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          if (waiting != null && !waiting.isCompleted) waiting.complete(ad);
        },
        onAdFailedToLoad: (_) {
          _rewarded = null;
          if (waiting != null && !waiting.isCompleted) waiting.complete(null);
        },
      ),
    );
  }

  void _loadInterstitial() {
    if (!_started) return;
    _loadingInterstitial = true;
    InterstitialAd.load(
      adUnitId: AdIds.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _loadingInterstitial = false;
          _interstitial = ad;
        },
        onAdFailedToLoad: (_) {
          _loadingInterstitial = false;
          _interstitial = null;
        },
      ),
    );
  }

  @override
  Future<bool> showRewarded() async {
    if (!_started) return false;
    var ad = _rewarded;
    if (ad == null) {
      final waiting = Completer<RewardedAd?>();
      _loadRewarded(waiting: waiting);
      ad = await waiting.future.timeout(_loadTimeout, onTimeout: () => null);
      if (ad == null) return false;
    }
    _rewarded = null;
    var earned = false;
    final closed = Completer<bool>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete(earned);
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete(false);
      },
    );
    await ad.show(onUserEarnedReward: (_, _) => earned = true);
    return closed.future;
  }

  @override
  void prepareInterstitial() {
    if (_interstitial == null && !_loadingInterstitial) _loadInterstitial();
  }

  @override
  Future<void> showInterstitial() async {
    final ad = _interstitial;
    // Not loaded in time: no ad this time (the next due one is requested
    // when its win screen opens).
    if (ad == null) return;
    _interstitial = null;
    final closed = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete();
      },
    );
    await ad.show();
    return closed.future;
  }

  @override
  Future<void> showPrivacyOptions() {
    final closed = Completer<void>();
    ConsentForm.showPrivacyOptionsForm((_) => closed.complete());
    return closed.future;
  }
}
