import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  late ProviderContainer container;
  final empty = {CellPosition(0, 0), CellPosition(0, 1)};

  setUp(() {
    container = ProviderContainer(
      overrides: [
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: empty),
        ),
      ],
    );
    addTearDown(container.dispose);
  });

  GameController controller() =>
      container.read(gameControllerProvider.notifier);

  test('no game before a level is started', () {
    expect(container.read(gameControllerProvider), isNull);
  });

  test('startLevel loads the initial board', () {
    controller().startLevel(3);
    final game = container.read(gameControllerProvider)!;
    expect(game.level, 3);
    expect(game.board[CellPosition(0, 0)], CellSymbol.empty);
    expect(game.board[CellPosition(5, 5)], testSolution[CellPosition(5, 5)]);
  });

  test('tapping cycles empty -> star -> moon -> empty', () {
    controller().startLevel(1);
    final pos = CellPosition(0, 0);
    CellSymbol at() => container.read(gameControllerProvider)!.board[pos];
    controller().tapCell(pos);
    expect(at(), CellSymbol.star);
    controller().tapCell(pos);
    expect(at(), CellSymbol.moon);
    controller().tapCell(pos);
    expect(at(), CellSymbol.empty);
  });

  test('broken rules are reported live with their cells', () {
    // Row 0 starts as `..MSMM` (solution SSMSMM).
    controller().startLevel(1);
    controller().tapCell(CellPosition(0, 1)); // star: correct
    var game = container.read(gameControllerProvider)!;
    expect(game.violations, isEmpty);
    controller().tapCell(CellPosition(0, 1)); // moon: row has 4 moons
    game = container.read(gameControllerProvider)!;
    expect(game.violations, isNotEmpty);
    expect(game.errorCells, contains(CellPosition(0, 1)));
    expect(game.isWon, isFalse);
  });

  test('filling the solution wins and locks the board', () {
    controller().startLevel(1);
    controller().tapCell(CellPosition(0, 0)); // star
    controller().tapCell(CellPosition(0, 1)); // star
    var game = container.read(gameControllerProvider)!;
    expect(game.isWon, isTrue);
    controller().tapCell(CellPosition(0, 0));
    game = container.read(gameControllerProvider)!;
    expect(game.board[CellPosition(0, 0)], CellSymbol.star);
  });

  test('showHint then applyHint places the forced symbol', () {
    controller().startLevel(1);
    controller().showHint();
    var game = container.read(gameControllerProvider)!;
    final hint = game.hint!;
    expect(game.hintsUsed, 1);
    controller().applyHint();
    game = container.read(gameControllerProvider)!;
    expect(game.hint, isNull);
    expect(game.board[hint.target!], testSolution[hint.target!]);
  });

  test('a tap or dismiss hides the hint', () {
    controller().startLevel(1);
    controller().showHint();
    controller().dismissHint();
    expect(container.read(gameControllerProvider)!.hint, isNull);
    controller().showHint();
    controller().tapCell(CellPosition(0, 0));
    expect(container.read(gameControllerProvider)!.hint, isNull);
  });

  test('tapping a locked cell does nothing', () {
    controller().startLevel(1);
    final before = container.read(gameControllerProvider)!.board;
    controller().tapCell(CellPosition(3, 3));
    expect(container.read(gameControllerProvider)!.board, before);
  });
}
