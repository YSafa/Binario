import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/level_board.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late FakeLevelBoardService board;
  final now = DateTime.utc(2026, 12, 19, 10);

  Future<void> pumpApp(WidgetTester tester, {int currentLevel = 1}) async {
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(
          MemoryStorage(
            settings: const AppSettings(tutorialDone: true),
            progress: Progress(
              currentLevel: currentLevel,
              solvedCount: currentLevel - 1,
            ),
          ),
        ),
        dailyServiceProvider.overrideWithValue(
          FakeDailyService(clock: () => now),
        ),
        levelBoardServiceProvider.overrideWithValue(board),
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
  }

  Future<void> openLevelsTab(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('home-leaderboard')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('leaderboard-levels-tab')));
    await tester.pumpAndSettle();
  }

  setUp(() => board = FakeLevelBoardService());

  testWidgets('the menu sends the best solved level', (tester) async {
    await pumpApp(tester, currentLevel: 58);
    expect(board.submitted, [57]);
  });

  testWidgets('a new player sends nothing', (tester) async {
    await pumpApp(tester);
    expect(board.submitted, isEmpty);
  });

  testWidgets('the levels tab lists the best players and the player', (
    tester,
  ) async {
    await pumpApp(tester, currentLevel: 120);
    await openLevelsTab(tester);
    expect(find.byKey(const ValueKey('level-board-note')), findsOneWidget);
    expect(find.byKey(const ValueKey('level-board-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('level-board-me')), findsOneWidget);
    expect(find.text('119'), findsOneWidget);
    // The daily prizes line belongs to the daily tabs only.
    expect(find.textContaining('75'), findsNothing);
  });

  testWidgets('without a profile name it asks for one', (tester) async {
    board.name = null;
    await pumpApp(tester, currentLevel: 10);
    expect(board.submitted, isEmpty);
    await openLevelsTab(tester);
    expect(
      find.byKey(const ValueKey('level-board-needs-name')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('level-board-choose-name')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('profile-name-dialog')), findsOneWidget);
    board.name = 'Yeni Ad';
    await tester.enterText(
      find.byKey(const ValueKey('profile-name-field')),
      'Yeni Ad',
    );
    await tester.tap(find.byKey(const ValueKey('profile-name-save')));
    await tester.pumpAndSettle();
    // Saving the name sent the best level and the board shows the player.
    expect(board.submitted, [9]);
    expect(find.byKey(const ValueKey('level-board-me')), findsOneWidget);
  });
}
