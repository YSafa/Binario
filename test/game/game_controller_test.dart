import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  late ProviderContainer container;
  final empty = {CellPosition(0, 0), CellPosition(0, 1)};

  setUp(() {
    container = ProviderContainer(overrides: [
      levelGeneratorProvider.overrideWithValue((_) => testLevel(empty: empty)),
    ]);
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

  test('tapping cycles empty -> sun -> moon -> empty', () {
    controller().startLevel(1);
    final pos = CellPosition(0, 0);
    CellSymbol at() => container.read(gameControllerProvider)!.board[pos];
    controller().tapCell(pos);
    expect(at(), CellSymbol.sun);
    controller().tapCell(pos);
    expect(at(), CellSymbol.moon);
    controller().tapCell(pos);
    expect(at(), CellSymbol.empty);
  });

  test('tapping a locked cell does nothing', () {
    controller().startLevel(1);
    final before = container.read(gameControllerProvider)!.board;
    controller().tapCell(CellPosition(3, 3));
    expect(container.read(gameControllerProvider)!.board, before);
  });
}
