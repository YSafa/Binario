import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/tutorial.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

void main() {
  late MemoryStorage storage;

  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    Progress progress = const Progress(),
  }) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    storage = MemoryStorage(progress: progress);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(storage),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {CellPosition(0, 0), CellPosition(0, 1)}),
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
    return container;
  }

  /// Lets transitions finish; the hinted cell pulses forever, so
  /// pumpAndSettle would never return.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Taps [pos] until it shows [symbol].
  Future<void> fill(
    WidgetTester tester,
    CellPosition pos,
    CellSymbol symbol,
  ) async {
    const order = [CellSymbol.star, CellSymbol.moon];
    for (var i = 0; i <= order.indexOf(symbol); i++) {
      await tester.tap(find.byKey(ValueKey(pos)));
      await tester.pump();
    }
  }

  testWidgets('a new player goes through the tutorial into level 1', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    expect(find.text('1 / 5'), findsOneWidget);

    for (final step in Tutorial().steps.where((s) => s.target != null)) {
      await fill(tester, step.target!, step.symbol!);
      await tester.pump(const Duration(milliseconds: 800));
      await settle(tester);
    }
    expect(find.text('5 / 5'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('tutorial-start')));
    await settle(tester);
    expect(container.read(gameControllerProvider)!.level, 1);
    expect(storage.loadSettings().tutorialDone, isTrue);
  });

  testWidgets('a wrong symbol is pointed out and the step waits', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    final lessons = Tutorial().steps.where((s) => s.target != null).toList();
    // Do the first three lessons; the fourth wants a moon.
    for (final step in lessons.take(3)) {
      await fill(tester, step.target!, step.symbol!);
      await tester.pump(const Duration(milliseconds: 800));
      await settle(tester);
    }
    final markLesson = lessons[3];
    expect(markLesson.symbol, CellSymbol.moon);
    await fill(tester, markLesson.target!, CellSymbol.star); // one tap: wrong
    expect(find.text('Henüz değil, bir kez daha dokun.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('4 / 5'), findsOneWidget);
  });

  testWidgets('skipping the tutorial starts level 1', (tester) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('tutorial-skip')));
    await settle(tester);
    expect(container.read(gameControllerProvider)!.level, 1);
    expect(storage.loadSettings().tutorialDone, isTrue);
  });

  testWidgets('players further along also see it once, then their level', (
    tester,
  ) async {
    final container = await pumpApp(
      tester,
      progress: const Progress(currentLevel: 3, solvedCount: 2),
    );
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    expect(find.text('1 / 5'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tutorial-skip')));
    await settle(tester);
    expect(container.read(gameControllerProvider)!.level, 3);

    // Back on the menu, the next play goes straight to the level.
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    expect(find.text('1 / 5'), findsNothing);
  });

  testWidgets('the rules window can open the tutorial again', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Nasıl oynanır?'));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('open-tutorial')));
    await settle(tester);
    expect(find.text('1 / 5'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tutorial-skip')));
    await settle(tester);
    expect(find.byKey(const ValueKey('play-button')), findsOneWidget);
  });
}
