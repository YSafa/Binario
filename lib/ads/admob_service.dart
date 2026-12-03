import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_service.dart';

/// AdMob ad unit ids. These are Google's public **test** ids, which always
/// serve test ads and are safe to click. Before a store release they are
/// replaced with the app's own ids from the AdMob console (and the app id in
/// `android/app/src/main/AndroidManifest.xml` with the real one).
abstract final class AdIds {
  static const rewarded = 'ca-app-pub-3940256099942544/5224354917';
  static const interstitial = 'ca-app-pub-3940256099942544/1033173712';
}

/// [AdService] backed by Google AdMob (Android).
///
/// At start-up it asks Google's consent SDK (UMP) whether a consent form is
/// needed (EEA / UK players) and shows it, and only starts the ad SDK when
/// ads may be requested. One rewarded and one full-screen ad are kept
/// loaded, so they open without a wait.
class AdMobService implements AdService {
  RewardedAd? _rewarded;
  InterstitialAd? _interstitial;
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
    await MobileAds.instance.initialize();
    _started = true;
    _loadRewarded();
    _loadInterstitial();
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
    InterstitialAd.load(
      adUnitId: AdIds.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (_) => _interstitial = null,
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
        _loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete(false);
        _loadRewarded();
      },
    );
    await ad.show(onUserEarnedReward: (_, _) => earned = true);
    return closed.future;
  }

  @override
  Future<void> showInterstitial() async {
    final ad = _interstitial;
    if (ad == null) {
      _loadInterstitial();
      return;
    }
    _interstitial = null;
    final closed = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        closed.complete();
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        closed.complete();
        _loadInterstitial();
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
