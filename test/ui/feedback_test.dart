import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:binario/ui/game_screen.dart';
import 'package:binario/ui/l10n.dart';
import 'package:binario/ui/widgets/board_view.dart';
import 'package:binario/version.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  // Row 0 starts as `..MSMM` (solution SSMSMM): a moon at (0,1) breaks the
  // "at most three moons" rule.
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<ProviderContainer> pumpGame(WidgetTester tester) async {
    final container = ProviderContainer(
      overrides: [
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(gameControllerProvider.notifier).startLevel(1);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: gameLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameScreen(),
        ),
      ),
    );
    return container;
  }

  Set<CellPosition> shownErrors(WidgetTester tester) =>
      tester.widget<BoardView>(find.byType(BoardView)).errorCells;

  testWidgets('a rule break is shown only after a short delay', (tester) async {
    final container = await pumpGame(tester);
    final controller = container.read(gameControllerProvider.notifier);
    controller
      ..tapCell(b)
      ..tapCell(b); // moon: four moons in row 0
    await tester.pump();
    expect(container.read(gameControllerProvider)!.errorCells, isNotEmpty);
    expect(shownErrors(tester), isEmpty);

    await tester.pump(const Duration(milliseconds: 1100));
    expect(shownErrors(tester), contains(b));

    // Fixing it hides the error at once.
    controller.tapCell(b); // empty again
    await tester.pump();
    expect(shownErrors(tester), isEmpty);
  });

  testWidgets('a slip fixed within the delay is never shown', (tester) async {
    final container = await pumpGame(tester);
    final controller = container.read(gameControllerProvider.notifier);
    controller
      ..tapCell(b)
      ..tapCell(b); // moon: broken
    await tester.pump(const Duration(milliseconds: 500));
    controller.tapCell(b); // empty: fixed
    await tester.pump(const Duration(milliseconds: 1100));
    expect(shownErrors(tester), isEmpty);
  });

  testWidgets('the game screen shows the level, not the big title', (
    tester,
  ) async {
    await pumpGame(tester);
    expect(find.text('CELESTIAL GRID'), findsNothing);
    expect(tester.widget<Text>(find.byKey(const ValueKey('level'))).data, '1');
  });

  testWidgets('the menu has a statistics button', (tester) async {
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(
            progress: const Progress(
              currentLevel: 4,
              solvedCount: 3,
              totalTime: Duration(minutes: 3),
              bestTime: Duration(seconds: 40),
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BinarioApp(),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('stats-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('stats-dialog')), findsOneWidget);
    expect(find.text('00:40'), findsOneWidget);
    expect(find.text('01:00'), findsOneWidget); // average of 3 min / 3
  });

  testWidgets('the settings window shows the app version', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BinarioApp()));
    await tester.tap(find.byKey(const ValueKey('home-settings')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('app-version'))).data,
      'Celestial Grid · Sürüm $appVersion',
    );
  });
}
