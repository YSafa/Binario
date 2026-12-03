import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:binario/ui/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

/// Screens must come to rest: an endless animation keeps the phone drawing
/// 60 frames a second (with blurs and glows), which stutters on weak phones
/// and drains the battery. Short effects are fine; endless ones are not.
void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  Future<ProviderContainer> openLevel(
    WidgetTester tester, {
    bool mark = false,
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(
          MemoryStorage(settings: const AppSettings(tutorialDone: true)),
        ),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(
            empty: {a, b},
            constraints: [if (mark) Constraint(a, b, ConstraintType.different)],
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
    await tester.tap(find.byKey(const ValueKey('play-button')));
    await tester.pumpAndSettle();
    return container;
  }

  /// Fails if animations are still running after [limit].
  Future<void> expectSettles(WidgetTester tester, {int seconds = 10}) async {
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      Duration(seconds: seconds),
    );
  }

  testWidgets('the game screen is at rest while waiting for a move', (
    tester,
  ) async {
    await openLevel(tester);
    await expectSettles(tester);
  });

  testWidgets('a shown hint pulses for a while, then rests', (tester) async {
    final container = await openLevel(tester);
    container.read(gameControllerProvider.notifier).showHint();
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isTrue);
    await expectSettles(tester);
  });

  testWidgets('a broken mark pulses for a while, then rests', (tester) async {
    final container = await openLevel(tester, mark: true);
    final controller = container.read(gameControllerProvider.notifier);
    controller
      ..tapCell(a)
      ..tapCell(b); // star, star across a × mark
    await tester.pump(const Duration(seconds: 2)); // error delay
    await expectSettles(tester);
  });

  testWidgets('the win screen rests after its entrance', (tester) async {
    final container = await openLevel(tester);
    final controller = container.read(gameControllerProvider.notifier);
    for (final p in [a, b]) {
      while (container.read(gameControllerProvider)!.board[p] !=
          testSolution[p]) {
        controller.tapCell(p);
      }
    }
    await tester.pump();
    expect(find.byKey(const ValueKey('win-panel')), findsOneWidget);
    await expectSettles(tester);
  });
}
