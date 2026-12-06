import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';

export '../storage/game_storage.dart' show AdState;

/// When ads may appear. Kept in one place so the numbers are easy to tune;
/// the game should stay calm, so ads never interrupt a level.
abstract final class AdRules {
  /// No full-screen ad before this level is passed, so new players settle
  /// in first.
  static const adFreeLevels = 10;

  /// A full-screen ad after every this many solved levels, shown only when
  /// the player leaves the win screen.
  static const interstitialEvery = 3;

  /// Dust for watching an ad when the player runs short.
  static const dustAdReward = 10;

  /// How many of those a day.
  static const dustAdsPerDay = 5;
}

/// `yyyymmdd` of [time], the key of the daily ad count.
int dayKey(DateTime time) => time.year * 10000 + time.month * 100 + time.day;

/// The ad bookkeeping, saved as `ads.v1`.
final adsProvider = NotifierProvider<AdsController, AdState>(AdsController.new);

/// Decides when ads may show and counts them. Showing them is the job of
/// the `AdService` in `ads/`.
class AdsController extends Notifier<AdState> {
  @override
  AdState build() => ref.read(storageProvider).loadAds();

  /// Counts a solved level towards the next full-screen ad.
  void recordSolve() => _save(
    state.copyWith(solvesSinceInterstitial: state.solvesSinceInterstitial + 1),
  );

  /// Whether leaving the win screen of [level] should show a full-screen
  /// ad. Never for an ad-free player, in the first [AdRules.adFreeLevels]
  /// levels, or right after the player chose to watch an ad on that win
  /// screen.
  bool interstitialDue(int level, {bool watchedRewarded = false}) =>
      !state.adFree &&
      level > AdRules.adFreeLevels &&
      !watchedRewarded &&
      state.solvesSinceInterstitial >= AdRules.interstitialEvery;

  /// Starts counting again after a full-screen ad.
  void interstitialShown() => _save(state.copyWith(solvesSinceInterstitial: 0));

  /// "Watch an ad for dust" rewards left on the day of [now].
  int dustAdsLeft(DateTime now) {
    final used = state.dustAdsDay == dayKey(now) ? state.dustAdsToday : 0;
    return AdRules.dustAdsPerDay - used;
  }

  /// Counts a "watch an ad for dust" reward on the day of [now].
  void dustAdWatched(DateTime now) {
    final today = dayKey(now);
    final used = state.dustAdsDay == today ? state.dustAdsToday : 0;
    _save(state.copyWith(dustAdsDay: today, dustAdsToday: used + 1));
  }

  /// Switches full-screen ads off for good (or on again with `false`, only
  /// used by tests). The "watch an ad for dust" offer stays: it is the
  /// player's choice.
  void setAdFree(bool adFree) {
    if (state.adFree != adFree) _save(state.copyWith(adFree: adFree));
  }

  void _save(AdState ads) {
    state = ads;
    ref.read(storageProvider).saveAds(ads);
  }
}
