import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/progress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  late ProviderContainer container;
  var now = DateTime(2026, 1, 1, 12);

  setUp(() {
    now = DateTime(2026, 1, 1, 12);
    container = ProviderContainer(
      overrides: [
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {CellPosition(0, 0), CellPosition(0, 1)}),
        ),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(container.dispose);
  });

  GameController controller() =>
      container.read(gameControllerProvider.notifier);
  Duration elapsed() => container.read(gameControllerProvider)!.elapsedAt(now);

  test('the clock runs, pauses and resumes', () {
    controller().startLevel(1);
    now = now.add(const Duration(seconds: 30));
    expect(elapsed(), const Duration(seconds: 30));

    controller().pause();
    now = now.add(const Duration(minutes: 5));
    expect(elapsed(), const Duration(seconds: 30));

    controller().resume();
    now = now.add(const Duration(seconds: 10));
    expect(elapsed(), const Duration(seconds: 40));
  });

  test('the clock stops when the level is won', () {
    controller().startLevel(1);
    now = now.add(const Duration(seconds: 20));
    controller().tapCell(CellPosition(0, 0));
    controller().tapCell(CellPosition(0, 1));
    expect(container.read(gameControllerProvider)!.isWon, isTrue);
    now = now.add(const Duration(minutes: 1));
    expect(elapsed(), const Duration(seconds: 20));
    controller().resume();
    expect(container.read(gameControllerProvider)!.runningSince, isNull);
  });

  test('undo restores earlier boards one move at a time', () {
    controller().startLevel(1);
    final start = container.read(gameControllerProvider)!.board;
    expect(container.read(gameControllerProvider)!.canUndo, isFalse);

    controller().tapCell(CellPosition(0, 0)); // star (first move)
    final afterFirst = container.read(gameControllerProvider)!.board;
    controller().tapCell(CellPosition(0, 1), reverse: true); // another cell

    controller().undo();
    expect(container.read(gameControllerProvider)!.board, afterFirst);
    controller().undo();
    expect(container.read(gameControllerProvider)!.board, start);
    expect(container.read(gameControllerProvider)!.canUndo, isFalse);
  });

  test('applying a hint can be undone', () {
    controller().startLevel(1);
    final start = container.read(gameControllerProvider)!.board;
    controller().showHint();
    controller().applyHint();
    controller().undo();
    expect(container.read(gameControllerProvider)!.board, start);
  });

  test('winning unlocks the next level', () {
    expect(container.read(progressProvider).currentLevel, 1);
    controller().startLevel(1);
    controller().tapCell(CellPosition(0, 0));
    controller().tapCell(CellPosition(0, 1));
    expect(container.read(progressProvider).currentLevel, 2);
  });

  test('replaying an old level does not move progress back', () {
    container.read(progressProvider.notifier).levelCompleted(5);
    controller().startLevel(2);
    controller().tapCell(CellPosition(0, 0));
    controller().tapCell(CellPosition(0, 1));
    expect(container.read(progressProvider).currentLevel, 6);
  });
}
