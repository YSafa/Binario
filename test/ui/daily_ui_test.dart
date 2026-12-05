import 'package:binario/core/model.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late DateTime now;
  late FakeDailyService service;

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    // A tall phone, so the game screen's buttons and win box are on screen.
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(
          MemoryStorage(settings: const AppSettings(tutorialDone: true)),
        ),
        dailyServiceProvider.overrideWithValue(service),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BinarioApp(),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  setUp(() {
    now = DateTime.utc(2026, 12, 6, 9);
    service = FakeDailyService(clock: () => now);
  });

  /// Fills the daily board with its solution.
  void solveDaily(ProviderContainer container) {
    final controller = container.read(dailyGameControllerProvider.notifier);
    final game = container.read(dailyGameControllerProvider)!;
    for (final p in game.board.positions) {
      if (game.board[p] != CellSymbol.empty) continue;
      controller.tapCell(p);
      if (game.generated.solution[p] == CellSymbol.moon) controller.tapCell(p);
    }
  }

  Finder daily() => find.byKey(const ValueKey('daily-button'));

  testWidgets('the menu shows the daily button with the difficulty', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(daily(), findsOneWidget);
    expect(find.textContaining('GÜNLÜK BULMACA · '), findsOneWidget);
  });

  testWidgets('first daily: name, rules, then the daily game', (tester) async {
    await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('profile-name-dialog')), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'a!',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    expect(find.text('Bu ad kurallara uymuyor.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'Yıldız Avcısı',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    expect(await service.profileName(), 'Yıldız Avcısı');
    expect(find.byKey(const ValueKey('daily-start-dialog')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();
    expect(find.text('GÜNLÜK'), findsOneWidget);
    expect(find.byKey(const ValueKey('daily-difficulty')), findsOneWidget);
    expect(find.byKey(const ValueKey('rewind-button')), findsNothing);
    expect(find.text('1 ÜCRETSİZ'), findsOneWidget);
    expect(find.text('10 ÜCRETSİZ'), findsOneWidget);

    // Back in the menu the button continues the daily.
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await tester.pumpAndSettle();
    expect(find.text('GÜNLÜĞE DEVAM ET'), findsOneWidget);
  });

  testWidgets('without internet a dialog explains it', (tester) async {
    service.offline = true;
    await pumpApp(tester);
    expect(find.text('GÜNLÜK BULMACA'), findsOneWidget);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('daily-problem-offline')), findsOneWidget);
    expect(find.text('İnternet yok'), findsOneWidget);
  });

  testWidgets('cancelling the rules does not start the clock', (tester) async {
    await service.setProfileName('Tester');
    final container = await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(container.read(dailyGameControllerProvider), isNull);
    expect(container.read(dailyProvider).data.game, isNull);
  });

  testWidgets('a daily win shows the place, the top and the leaderboard', (
    tester,
  ) async {
    await service.setProfileName('Tester');
    final container = await pumpApp(tester);
    await tester.tap(daily());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('daily-start')));
    await tester.pumpAndSettle();

    now = now.add(const Duration(seconds: 30));
    solveDaily(container);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);
    expect(find.byKey(const ValueKey('daily-rank')), findsOneWidget);
    expect(find.text('BUGÜNÜN SIRALAMASI · #1'), findsOneWidget);
    expect(find.byKey(const ValueKey('watch-ad')), findsNothing);
    await tester.pump();
    expect(find.byKey(const ValueKey('leaderboard-me')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('next-level')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leaderboard-note')), findsOneWidget);
    expect(find.text("Gün 00:00 UTC'de değişir"), findsOneWidget);
    expect(find.byKey(const ValueKey('leaderboard-me')), findsOneWidget);
    expect(find.byKey(const ValueKey('leaderboard-5')), findsOneWidget);

    await tester.tap(find.text('Dün'));
    await tester.pumpAndSettle();
    expect(find.text('Bu günün bulmacasını çözmedin.'), findsOneWidget);

    // The menu now shows today's place and when the next puzzle comes.
    await tester.tap(find.byKey(const ValueKey('leaderboard-back')));
    await tester.pumpAndSettle();
    expect(find.text('BUGÜNÜN SIRALAMASI · #1'), findsOneWidget);
    expect(find.text('Yeni bulmaca: 14 sa 59 dk'), findsOneWidget);
  });
}
