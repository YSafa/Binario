import 'package:binario/core/model.dart';
import 'package:binario/game/economy.dart';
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

  /// Lets transitions finish; the hinted cell pulses for a while, so
  /// pumpAndSettle is avoided.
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

  /// Presses the lesson's helper, if it teaches one.
  Future<void> pressHelper(WidgetTester tester, TutorialStep step) async {
    final helper = step.helper;
    if (helper == null) return;
    await tester.tap(find.byKey(ValueKey('tutorial-${helper.name}')));
    await tester.pump();
  }

  /// Does one lesson: its helper first, then the target.
  Future<void> doLesson(WidgetTester tester, TutorialStep step) async {
    await pressHelper(tester, step);
    await fill(tester, step.target!, step.symbol!);
    await tester.pump(const Duration(milliseconds: 800));
    await settle(tester);
  }

  /// Closes the helper rules window shown when the tutorial ends.
  Future<void> closeRules(WidgetTester tester) async {
    expect(find.byKey(const ValueKey('helper-rules')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('helper-rules-ok')));
    await settle(tester);
  }

  List<TutorialStep> lessons() =>
      Tutorial().steps.where((s) => s.target != null).toList();

  testWidgets('a new player goes through the tutorial into level 1', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    expect(find.text('1 / 5'), findsOneWidget);

    for (final step in lessons()) {
      await doLesson(tester, step);
    }
    expect(find.text('5 / 5'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('tutorial-start')));
    await settle(tester);
    await closeRules(tester);
    expect(container.read(gameControllerProvider)!.level, 1);
    expect(storage.loadSettings().tutorialDone, isTrue);
  });

  testWidgets('a helper lesson waits for its helper; other helpers are off', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    final all = lessons();
    await doLesson(tester, all[0]);

    // The hint lesson: the target ignores taps until İpucu is pressed.
    final hintLesson = all[1];
    expect(hintLesson.helper, Helper.hint);
    await tester.tap(find.byKey(ValueKey(hintLesson.target!)));
    await tester.pump();
    expect(find.text('2 / 5'), findsOneWidget);
    final undo = tester.widget<GestureDetector>(
      find.descendant(
        of: find.byKey(const ValueKey('tutorial-undo')),
        matching: find.byType(GestureDetector),
      ),
    );
    expect(undo.onTap, isNull, reason: 'not this lesson');
    await doLesson(tester, hintLesson);
    expect(find.text('3 / 5'), findsOneWidget);
  });

  testWidgets('a wrong symbol is pointed out and the step waits', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    final all = lessons();
    for (final step in all.take(3)) {
      await doLesson(tester, step);
    }
    // The mark lesson: Hatasız first, then it wants a moon.
    final markLesson = all[3];
    expect(markLesson.symbol, CellSymbol.moon);
    await pressHelper(tester, markLesson);
    await fill(tester, markLesson.target!, CellSymbol.star); // one tap: wrong
    expect(find.text('Henüz değil, bir kez daha dokun.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('4 / 5'), findsOneWidget);
  });

  testWidgets('skipping the tutorial shows the helper rules, then level 1', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('tutorial-skip')));
    await settle(tester);
    await closeRules(tester);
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
    await closeRules(tester);
    expect(container.read(gameControllerProvider)!.level, 3);

    // Back on the menu, the next play goes straight to the level.
    await tester.tap(find.byKey(const ValueKey('game-back')));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await settle(tester);
    expect(find.text('1 / 5'), findsNothing);
  });

  testWidgets('the rules window explains the helpers and opens the tutorial', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Nasıl oynanır?'));
    await settle(tester);
    expect(find.byKey(const ValueKey('rules-helpers')), findsOneWidget);
    expect(find.textContaining('1 ücretsiz ipucu ve 10'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('open-tutorial')));
    await settle(tester);
    expect(find.text('1 / 5'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tutorial-skip')));
    await settle(tester);
    await closeRules(tester);
    expect(find.byKey(const ValueKey('play-button')), findsOneWidget);
  });
}
