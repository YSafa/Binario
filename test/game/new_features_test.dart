import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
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

  test('moves count up, undo takes one back, and they are saved', () {
    controller()
      ..tapCell(a)
      ..tapCell(a);
    expect(moves(), 2);
    expect(container.read(gameControllerProvider)!.lastMove, a);
    controller().undo();
    expect(moves(), 1);
    expect(storage.loadGame()!.moves, 1);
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
