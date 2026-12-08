import 'package:binario/ads/ad_service.dart';
import 'package:binario/core/model.dart';
import 'package:binario/game/ads.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<ProviderContainer> pumpGame(
    WidgetTester tester, {
    AdService ads = const NoAdService(),
    int level = 1,
    Wallet wallet = Wallet.initial,
    AdState adState = const AdState(),
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(
            settings: const AppSettings(tutorialDone: true),
            progress: Progress(currentLevel: level),
            wallet: wallet,
            ads: adState,
          ),
        ),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
        adServiceProvider.overrideWithValue(ads),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BinarioApp(),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> solve(WidgetTester tester, ProviderContainer container) async {
    final controller = container.read(gameControllerProvider.notifier);
    for (final p in [a, b]) {
      while (container.read(gameControllerProvider)!.board[p] !=
          testSolution[p]) {
        controller.tapCell(p);
      }
    }
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the buttons show the free hints and undos left', (tester) async {
    final container = await pumpGame(tester);
    expect(find.text('1 ÜCRETSİZ'), findsOneWidget);
    expect(find.text('10 ÜCRETSİZ'), findsOneWidget);

    final controller = container.read(gameControllerProvider.notifier);
    controller
      ..tapCell(a)
      ..undo();
    await tester.pump();
    expect(find.text('9 ÜCRETSİZ'), findsOneWidget);
  });

  testWidgets('without ads (Windows) there is no ad button', (tester) async {
    final container = await pumpGame(tester);
    await solve(tester, container);
    expect(find.byKey(const ValueKey('next-level')), findsOneWidget);
    expect(find.byKey(const ValueKey('watch-ad')), findsNothing);
  });

  testWidgets('a watched ad doubles the win\'s dust, once', (tester) async {
    final ads = FakeAdService();
    final container = await pumpGame(tester, ads: ads);
    await solve(tester, container);
    final game = container.read(gameControllerProvider)!;
    final earned = game.reward.dust;
    final dust = container.read(walletProvider).dust;

    await tester.ensureVisible(find.byKey(const ValueKey('watch-ad')));
    await tester.tap(find.byKey(const ValueKey('watch-ad')));
    await tester.pump();
    expect(ads.rewardedShown, 1);
    expect(container.read(walletProvider).dust, dust + earned);
    expect(container.read(gameControllerProvider)!.reward.dust, earned * 2);
    expect(find.byKey(const ValueKey('watch-ad')), findsNothing);
  });

  testWidgets('an ad closed early gives nothing', (tester) async {
    final ads = FakeAdService(rewardEarned: false);
    final container = await pumpGame(tester, ads: ads);
    await solve(tester, container);
    final dust = container.read(walletProvider).dust;
    await tester.ensureVisible(find.byKey(const ValueKey('watch-ad')));
    await tester.tap(find.byKey(const ValueKey('watch-ad')));
    await tester.pump();
    expect(container.read(walletProvider).dust, dust);
    expect(
      find.text('Şu an reklam yüklenemedi. Biraz sonra tekrar dene.'),
      findsOneWidget,
    );
  });

  testWidgets('a full-screen ad comes every third solve after level 10, '
      'when leaving the win screen', (tester) async {
    final ads = FakeAdService();
    final container = await pumpGame(
      tester,
      ads: ads,
      level: 12,
      adState: const AdState(solvesSinceInterstitial: 2),
    );
    expect(ads.interstitialsPrepared, 0, reason: 'nothing requested early');
    await solve(tester, container);
    expect(ads.interstitialsShown, 0, reason: 'never during a level');
    expect(ads.interstitialsPrepared, 1, reason: 'requested on the win');
    await tester.ensureVisible(find.byKey(const ValueKey('win-menu')));
    await tester.tap(find.byKey(const ValueKey('win-menu')));
    await tester.pumpAndSettle();
    expect(ads.interstitialsShown, 1);
    expect(container.read(adsProvider).solvesSinceInterstitial, 0);
  });

  testWidgets('no full-screen ad in the first ten levels', (tester) async {
    final ads = FakeAdService();
    final container = await pumpGame(
      tester,
      ads: ads,
      level: 5,
      adState: const AdState(solvesSinceInterstitial: 5),
    );
    await solve(tester, container);
    await tester.ensureVisible(find.byKey(const ValueKey('win-menu')));
    await tester.tap(find.byKey(const ValueKey('win-menu')));
    await tester.pumpAndSettle();
    expect(ads.interstitialsShown, 0);
    expect(ads.interstitialsPrepared, 0, reason: 'not requested either');
  });

  testWidgets('an ad-free player gets no full-screen ad requested', (
    tester,
  ) async {
    final ads = FakeAdService();
    final container = await pumpGame(
      tester,
      ads: ads,
      level: 12,
      adState: const AdState(solvesSinceInterstitial: 2, adFree: true),
    );
    await solve(tester, container);
    await tester.ensureVisible(find.byKey(const ValueKey('win-menu')));
    await tester.tap(find.byKey(const ValueKey('win-menu')));
    await tester.pumpAndSettle();
    expect(ads.interstitialsPrepared, 0);
    expect(ads.interstitialsShown, 0);
  });

  testWidgets('short of dust, an ad can be watched for 10 dust', (
    tester,
  ) async {
    final ads = FakeAdService();
    final container = await pumpGame(
      tester,
      ads: ads,
      wallet: const Wallet(dust: 0),
    );
    final controller = container.read(gameControllerProvider.notifier);
    controller.showHint(); // the free one
    controller.dismissHint();
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('hint-button')));
    await tester.pump();
    expect(find.byKey(const ValueKey('dust-ad')), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500)); // slide in
    await tester.tap(find.byKey(const ValueKey('dust-ad')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(container.read(walletProvider).dust, AdRules.dustAdReward);
    expect(
      container.read(adsProvider.notifier).dustAdsLeft(DateTime.now()),
      AdRules.dustAdsPerDay - 1,
    );
  });
}
