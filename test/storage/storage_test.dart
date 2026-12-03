import 'package:binario/core/model.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../helpers.dart';

void main() {
  final level = testLevel(empty: {CellPosition(0, 0), CellPosition(0, 1)});

  ProviderContainer containerWith(GameStorage storage) {
    final c = ProviderContainer(overrides: [
      storageProvider.overrideWithValue(storage),
      levelGeneratorProvider.overrideWithValue((_) => level),
    ]);
    addTearDown(c.dispose);
    return c;
  }

  group('JSON round-trips', () {
    test('Progress', () {
      const p = Progress(
        currentLevel: 7,
        solvedCount: 6,
        totalTime: Duration(minutes: 9),
        bestTime: Duration(seconds: 42),
        hintsUsed: 3,
        solvedWithoutHints: 4,
      );
      final q = Progress.fromJson(p.toJson());
      expect(q.toJson(), p.toJson());
      expect(q.averageTime, const Duration(seconds: 90));
    });

    test('SavedGame', () {
      const g = SavedGame(
        level: 3,
        board: 'SM\nMS',
        history: ['..\n..'],
        elapsed: Duration(seconds: 61),
        hintsUsed: 2,
      );
      expect(SavedGame.fromJson(g.toJson()).toJson(), g.toJson());
    });
  });

  group('progress', () {
    test('winning updates and saves statistics', () {
      final storage = MemoryStorage();
      final c = containerWith(storage);
      c.read(progressProvider.notifier)
        ..levelCompleted(1, time: const Duration(seconds: 50), hints: 2)
        ..levelCompleted(2, time: const Duration(seconds: 30));
      final p = storage.loadProgress();
      expect(p.currentLevel, 3);
      expect(p.solvedCount, 2);
      expect(p.bestTime, const Duration(seconds: 30));
      expect(p.bestTimeLevel, 2);
      expect(p.totalTime, const Duration(seconds: 80));
      expect(p.hintsUsed, 2);
      expect(p.solvedWithoutHints, 1);
    });

    test('is loaded from storage', () {
      final c = containerWith(
          MemoryStorage(progress: const Progress(currentLevel: 12)));
      expect(c.read(progressProvider).currentLevel, 12);
    });
  });

  group('unfinished game', () {
    test('every move is saved and restored after a restart', () {
      final storage = MemoryStorage();
      final first = containerWith(storage);
      first.read(gameControllerProvider.notifier)
        ..startLevel(4)
        ..tapCell(CellPosition(0, 0))
        ..showHint();
      final saved = storage.loadGame()!;
      expect(saved.level, 4);
      expect(saved.hintsUsed, 1);

      final second = containerWith(storage);
      final game = second.read(gameControllerProvider)!;
      expect(game.level, 4);
      expect(game.board[CellPosition(0, 0)], CellSymbol.star);
      expect(game.history, hasLength(1));
      expect(game.hintsUsed, 1);
      expect(game.runningSince, isNull, reason: 'restored paused');
    });

    test('winning clears the save', () {
      final storage = MemoryStorage();
      containerWith(storage).read(gameControllerProvider.notifier)
        ..startLevel(1)
        ..tapCell(CellPosition(0, 0))
        ..tapCell(CellPosition(0, 1));
      expect(storage.loadGame(), isNull);
    });

    test('a save that no longer fits the level is discarded', () {
      final storage = MemoryStorage(
        game: const SavedGame(level: 1, board: 'SM\nMS'),
      );
      expect(containerWith(storage).read(gameControllerProvider), isNull);
      expect(storage.loadGame(), isNull);
    });
  });

  group('SharedPreferencesStorage', () {
    test('persists progress and games', () async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.empty();
      final storage = await SharedPreferencesStorage.open();
      expect(storage.loadProgress().currentLevel, 1);
      expect(storage.loadGame(), isNull);

      await storage.saveProgress(const Progress(currentLevel: 5));
      await storage
          .saveGame(const SavedGame(level: 5, board: testSolutionText));
      final reopened = await SharedPreferencesStorage.open();
      expect(reopened.loadProgress().currentLevel, 5);
      expect(reopened.loadGame()!.level, 5);

      await reopened.clearGame();
      expect(reopened.loadGame(), isNull);
    });
  });
}

const testSolutionText = 'SSMSMM\nMMSMSS\nMSMSSM\nSMSMMS\nSMMSSM\nMSSMMS';
