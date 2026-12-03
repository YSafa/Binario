import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/settings.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  late ProviderContainer container;
  late MemoryStorage storage;
  final a = CellPosition(0, 0), b = CellPosition(0, 1);

  setUp(() {
    storage = MemoryStorage();
    container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(storage),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(gameControllerProvider.notifier).startLevel(1);
  });

  GameController controller() =>
      container.read(gameControllerProvider.notifier);
  int moves() => container.read(gameControllerProvider)!.moves;
  CellSymbol at(CellPosition p) =>
      container.read(gameControllerProvider)!.board[p];

  test('right click cycles empty -> moon -> star -> empty', () {
    controller().tapCell(a, reverse: true);
    expect(at(a), CellSymbol.moon);
    controller().tapCell(a, reverse: true);
    expect(at(a), CellSymbol.star);
    controller().tapCell(a, reverse: true);
    expect(at(a), CellSymbol.empty);
  });

  test('taps on different cells are separate moves; undo takes one back', () {
    controller()
      ..tapCell(a)
      ..tapCell(b, reverse: true);
    expect(moves(), 2);
    controller().undo();
    expect(moves(), 1);
    expect(at(b), CellSymbol.empty);
    expect(storage.loadGame()!.moves, 1);
  });

  test('consecutive taps on one cell are one move and one undo step', () {
    controller()
      ..tapCell(a) // star
      ..tapCell(a); // moon
    expect(at(a), CellSymbol.moon);
    expect(moves(), 1);
    controller().undo();
    expect(at(a), CellSymbol.empty);
    expect(moves(), 0);
  });

  test('cycling a cell back to where it started cancels the move', () {
    controller()
      ..tapCell(a) // star
      ..tapCell(a) // moon
      ..tapCell(a); // empty again
    expect(moves(), 0);
    expect(container.read(gameControllerProvider)!.canUndo, isFalse);
  });

  test('coming back to a cell after another one starts a new move', () {
    controller()
      ..tapCell(a)
      ..tapCell(b, reverse: true)
      ..tapCell(a);
    expect(moves(), 3);
  });

  test('a tap after an applied hint is its own move', () {
    controller().showHint();
    final target = container.read(gameControllerProvider)!.hint!.target!;
    controller()
      ..applyHint()
      ..tapCell(target);
    expect(moves(), 2);
  });

  test('a solve updates the overall move statistics', () {
    controller()
      ..tapCell(a)
      ..tapCell(b);
    final p = storage.loadProgress();
    expect(p.fewestMoves, 2);
    expect(p.fewestMovesLevel, 1);
    expect(p.averageMoves, 2);
  });

  test('the first solve of a level creates its record but is no "record"', () {
    controller()
      ..tapCell(a)
      ..tapCell(b);
    final game = container.read(gameControllerProvider)!;
    expect(game.newMoveRecord, isFalse);
    expect(game.newTimeRecord, isFalse);
    final record = storage.loadLevelRecords()[1]!;
    expect(record.fewestMoves, 2);
    expect(record.solvedWithoutHints, isTrue);
  });

  test('records are per level and slower replays keep the best time', () {
    storage.saveLevelRecords({
      1: const LevelRecord(bestTime: Duration.zero, fewestMoves: 9),
    });
    final c2 = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(storage),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
      ],
    );
    addTearDown(c2.dispose);
    c2.read(gameControllerProvider.notifier)
      ..startLevel(1)
      ..tapCell(a)
      ..tapCell(b);
    final game = c2.read(gameControllerProvider)!;
    expect(game.newTimeRecord, isFalse); // zero can never be beaten
    expect(game.newMoveRecord, isTrue); // 2 < 9
    final record = storage.loadLevelRecords()[1]!;
    expect(record.bestTime, Duration.zero);
    expect(record.fewestMoves, 2);
    expect(storage.loadLevelRecords()[2], isNull);
  });

  test('"Hatasız" goes back to the last board without wrong cells', () {
    final solution = container.read(gameControllerProvider)!.generated.solution;
    CellSymbol wrong(CellPosition p) =>
        solution[p] == CellSymbol.star ? CellSymbol.moon : CellSymbol.star;
    // Put the correct symbol in a, then a wrong one in b, then change a.
    void setCell(CellPosition p, CellSymbol s) {
      while (at(p) != s) {
        controller().tapCell(p);
      }
    }

    expect(container.read(gameControllerProvider)!.hasWrongCells, isFalse);
    setCell(a, solution[a]);
    controller().tapCell(b, reverse: true); // starts a new move on b
    setCell(b, wrong(b));
    expect(container.read(gameControllerProvider)!.hasWrongCells, isTrue);
    expect(moves(), 2);

    controller().rewindToLastCorrect();
    expect(at(a), solution[a]);
    expect(at(b), CellSymbol.empty);
    expect(moves(), 1);
    expect(container.read(gameControllerProvider)!.hasWrongCells, isFalse);

    // Nothing to fix: the button does nothing.
    controller().rewindToLastCorrect();
    expect(moves(), 1);
    expect(at(a), solution[a]);
  });

  test('"Hatasız" skips several wrong boards at once', () {
    final solution = container.read(gameControllerProvider)!.generated.solution;
    CellSymbol wrong(CellPosition p) =>
        solution[p] == CellSymbol.star ? CellSymbol.moon : CellSymbol.star;
    // Wrong a, then b (two moves) -> back to the empty start.
    while (at(a) != wrong(a)) {
      controller().tapCell(a);
    }
    controller().tapCell(b);
    expect(moves(), 2);
    controller().rewindToLastCorrect();
    expect(at(a), CellSymbol.empty);
    expect(at(b), CellSymbol.empty);
    expect(moves(), 0);
    expect(container.read(gameControllerProvider)!.canUndo, isFalse);
  });

  test('a solve with more moves keeps the old record', () {
    container.read(progressProvider.notifier).levelCompleted(7, moves: 1);
    controller()
      ..tapCell(a)
      ..tapCell(b);
    expect(container.read(gameControllerProvider)!.newMoveRecord, isFalse);
    expect(storage.loadProgress().fewestMoves, 1);
    expect(storage.loadProgress().fewestMovesLevel, 7);
  });

  test('restart clears the board and the moves, and can be undone', () {
    controller().tapCell(a);
    controller().restart();
    expect(at(a), CellSymbol.empty);
    expect(moves(), 0);
    controller().undo();
    expect(at(a), CellSymbol.star);
  });

  test('restart on an untouched board does nothing', () {
    controller().restart();
    expect(moves(), 0);
  });

  test('the winning move keeps lastMove for feedback', () {
    controller()
      ..tapCell(a)
      ..tapCell(b);
    final game = container.read(gameControllerProvider)!;
    expect(game.isWon, isTrue);
    expect(game.lastMove, b);
  });

  test('settings are saved', () {
    container.read(settingsProvider.notifier)
      ..setDarkMode(false)
      ..setSfxVolume(120);
    expect(storage.loadSettings().darkMode, isFalse);
    expect(storage.loadSettings().sfxVolume, 100);
  });
}
