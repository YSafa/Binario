import 'package:binario/game/ads.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late MemoryStorage storage;
  late ProviderContainer container;

  setUp(() {
    storage = MemoryStorage();
    container = ProviderContainer(
      overrides: [storageProvider.overrideWithValue(storage)],
    );
  });
  tearDown(() => container.dispose());

  AdsController ads() => container.read(adsProvider.notifier);

  test('a full-screen ad is due every third solve, never early', () {
    expect(ads().interstitialDue(20), isFalse);
    ads()
      ..recordSolve()
      ..recordSolve();
    expect(ads().interstitialDue(20), isFalse);
    ads().recordSolve();
    expect(ads().interstitialDue(20), isTrue);
    expect(ads().interstitialDue(10), isFalse, reason: 'first ten levels');
    expect(
      ads().interstitialDue(20, watchedRewarded: true),
      isFalse,
      reason: 'not right after a chosen ad',
    );
    ads().interstitialShown();
    expect(ads().interstitialDue(20), isFalse);
    expect(storage.loadAds().solvesSinceInterstitial, 0);
  });

  test('an ad-free player never gets a full-screen ad', () {
    for (var i = 0; i < 5; i++) {
      ads().recordSolve();
    }
    expect(ads().interstitialDue(20), isTrue);
    ads().setAdFree(true);
    expect(ads().interstitialDue(20), isFalse);
    expect(storage.loadAds().adFree, isTrue);
    expect(
      AdState.fromJson(storage.loadAds().toJson()).adFree,
      isTrue,
      reason: 'saved',
    );
    expect(ads().dustAdsLeft(DateTime(2026, 12, 7)), AdRules.dustAdsPerDay);
  });

  test('dust ads are limited per day and the count resets the next day', () {
    final today = DateTime(2026, 12, 3, 22);
    expect(ads().dustAdsLeft(today), AdRules.dustAdsPerDay);
    for (var i = 0; i < AdRules.dustAdsPerDay; i++) {
      ads().dustAdWatched(today);
    }
    expect(ads().dustAdsLeft(today), 0);
    expect(ads().dustAdsLeft(DateTime(2026, 12, 4, 1)), AdRules.dustAdsPerDay);
    ads().dustAdWatched(DateTime(2026, 12, 4, 1));
    expect(storage.loadAds().dustAdsToday, 1);
  });

  test('the ad bookkeeping is persisted', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final prefs = await SharedPreferencesStorage.open();
    expect(prefs.loadAds().solvesSinceInterstitial, 0);
    await prefs.saveAds(
      const AdState(solvesSinceInterstitial: 2, dustAdsDay: 20261203),
    );
    final loaded = (await SharedPreferencesStorage.open()).loadAds();
    expect(loaded.solvesSinceInterstitial, 2);
    expect(loaded.dustAdsDay, 20261203);
  });
}
