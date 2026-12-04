import 'package:binario/core/model.dart';
import 'package:binario/game/economy.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../helpers.dart';

void main() {
  final a = CellPosition(0, 0), b = CellPosition(0, 1);
  late MemoryStorage storage;
  late ProviderContainer container;

  ProviderContainer containerWith(MemoryStorage s) {
    final c = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(s),
        levelGeneratorProvider.overrideWithValue(
          (_) => testLevel(empty: {a, b}),
        ),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() {
    storage = MemoryStorage();
    container = containerWith(storage);
  });

  GameController controller() =>
      container.read(gameControllerProvider.notifier);
  Wallet wallet() => container.read(walletProvider);
  final start = Wallet.initial.dust;
  CellSymbol at(CellPosition p) =>
      container.read(gameControllerProvider)!.board[p];
  CellSymbol solution(CellPosition p) => testSolution[p];
  CellSymbol wrong(CellPosition p) =>
      solution(p) == CellSymbol.star ? CellSymbol.moon : CellSymbol.star;
  void setCell(CellPosition p, CellSymbol s) {
    while (at(p) != s) {
      controller().tapCell(p);
    }
  }

  void solve() {
    setCell(a, solution(a));
    controller().tapCell(b, reverse: true);
    setCell(b, solution(b));
  }

  group('rewards', () {
    test('rules: first solves earn, replays do not', () {
      Reward r({
        int level = 3,
        bool first = true,
        bool ch = false,
        int h = 0,
      }) => Economy.rewardFor(
        level: level,
        firstSolve: first,
        challenge: ch,
        hintsUsed: h,
      );
      expect(r().dust, 15);
      expect(r(h: 2).dust, 10);
      expect(r(ch: true).dust, 30);
      expect(r(first: false).isEmpty, isTrue);
      expect(r(level: 20).hintTokens, 1);
      expect(r(level: 20).undoTokens, 2);
      expect(r(level: 21).hintTokens, 0);
    });

    test('a new player starts with the starting dust', () {
      expect(wallet().dust, Wallet.initial.dust);
    });

    test('solving a new level adds dust; replaying it does not', () {
      controller().startLevel(1);
      solve();
      expect(container.read(gameControllerProvider)!.reward.dust, 15);
      expect(wallet().dust, start + 15);
      expect(storage.loadWallet().dust, start + 15);

      controller().startLevel(1); // a replay now
      solve();
      expect(container.read(gameControllerProvider)!.reward.isEmpty, isTrue);
      expect(wallet().dust, start + 15);
    });

    test('every tenth level also gives tokens', () {
      container.read(progressProvider.notifier).levelCompleted(9);
      controller().startLevel(10);
      solve();
      expect(wallet().hintTokens, 1);
      expect(wallet().undoTokens, 2);
    });
  });

  group('undo', () {
    test('the first ten undos of a level are free, then one dust', () {
      controller().startLevel(1);
      for (var i = 0; i < Economy.freeUndosPerLevel; i++) {
        controller().tapCell(a);
        expect(controller().undo(), PaidResult.done);
      }
      expect(wallet().dust, start);
      controller().tapCell(a);
      expect(controller().undo(), PaidResult.done);
      expect(wallet().dust, start - 1);
    });

    test('an undo token is used before dust', () {
      storage = MemoryStorage(wallet: const Wallet(dust: 0, undoTokens: 1));
      container = containerWith(storage);
      controller().startLevel(1);
      for (var i = 0; i < Economy.freeUndosPerLevel; i++) {
        controller().tapCell(a);
        controller().undo();
      }
      controller().tapCell(a);
      expect(controller().undo(), PaidResult.done);
      expect(wallet().undoTokens, 0);
      controller().tapCell(a);
      expect(controller().undo(), PaidResult.notEnoughDust);
      expect(at(a), isNot(CellSymbol.empty), reason: 'not undone');
    });

    test('used undos are saved with the unfinished level', () {
      controller().startLevel(1);
      controller().tapCell(a);
      controller().undo();
      expect(storage.loadGame()!.undosUsed, 1);
      final again = containerWith(storage);
      expect(again.read(gameControllerProvider)!.undosUsed, 1);
    });
  });

  group('hint', () {
    test('the first hint is free, the next costs five', () {
      controller().startLevel(1);
      expect(controller().showHint(), PaidResult.done);
      expect(wallet().dust, start);
      controller().dismissHint();
      expect(controller().showHint(), PaidResult.done);
      expect(wallet().dust, start - 5);
    });

    test('without dust no hint is shown', () {
      storage = MemoryStorage(wallet: const Wallet(dust: 4));
      container = containerWith(storage);
      controller().startLevel(1);
      controller().showHint();
      controller().dismissHint();
      expect(controller().showHint(), PaidResult.notEnoughDust);
      expect(container.read(gameControllerProvider)!.hint, isNull);
      expect(wallet().dust, 4);
    });
  });

  group('Hatasız', () {
    test('costs five even when the board has no mistake', () {
      controller().startLevel(1);
      setCell(a, solution(a));
      final board = container.read(gameControllerProvider)!.board;
      expect(controller().rewindToLastCorrect(), PaidResult.noMistakes);
      expect(wallet().dust, start - 5);
      expect(container.read(gameControllerProvider)!.board, board);
    });

    test('with a mistake it goes back and costs five', () {
      controller().startLevel(1);
      setCell(a, wrong(a));
      expect(controller().rewindToLastCorrect(), PaidResult.done);
      expect(at(a), CellSymbol.empty);
      expect(wallet().dust, start - 5);
    });

    test('needs five dust', () {
      storage = MemoryStorage(wallet: const Wallet(dust: 4));
      container = containerWith(storage);
      controller().startLevel(1);
      setCell(a, wrong(a));
      expect(controller().rewindToLastCorrect(), PaidResult.notEnoughDust);
      expect(at(a), wrong(a));
    });

    test('nothing to undo: nothing is paid', () {
      controller().startLevel(1);
      expect(controller().rewindToLastCorrect(), PaidResult.unavailable);
      expect(wallet().dust, start);
    });
  });

  test('the wallet is persisted', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final prefs = await SharedPreferencesStorage.open();
    expect(prefs.loadWallet().dust, Wallet.initial.dust);
    await prefs.saveWallet(
      const Wallet(dust: 12, hintTokens: 2, undoTokens: 3),
    );
    final reopened = await SharedPreferencesStorage.open();
    final w = reopened.loadWallet();
    expect([w.dust, w.hintTokens, w.undoTokens], [12, 2, 3]);
  });

  group('helper tokens', () {
    test('Hatasız cannot check the same board twice, for free', () {
      controller().startLevel(1);
      setCell(a, solution(a));
      expect(controller().rewindToLastCorrect(), PaidResult.noMistakes);
      expect(controller().rewindToLastCorrect(), PaidResult.alreadyChecked);
      expect(wallet().dust, start - 5, reason: 'the repeat is free');

      // After a new move it can be used again. (Filling b correctly would
      // win the level, so a turns wrong instead.)
      setCell(a, wrong(a));
      expect(controller().rewindToLastCorrect(), PaidResult.done);
      expect(at(a), solution(a));
      expect(wallet().dust, start - 10);
    });

    test('a Hatasız token is used before dust', () {
      storage = MemoryStorage(wallet: const Wallet(dust: 0, rewindTokens: 1));
      container = containerWith(storage);
      controller().startLevel(1);
      setCell(a, wrong(a));
      expect(controller().rewindToLastCorrect(), PaidResult.done);
      expect(wallet().rewindTokens, 0);
      setCell(a, wrong(a));
      expect(controller().rewindToLastCorrect(), PaidResult.notEnoughDust);
    });

    test('the shop sells tokens at the price of one use', () {
      final shop = container.read(walletProvider.notifier);
      expect(shop.buy(Helper.hint, 3), isTrue);
      expect(wallet().hintTokens, 3);
      expect(wallet().dust, start - 15);
      expect(shop.buy(Helper.rewind, 2), isTrue);
      expect(wallet().rewindTokens, 2);
      expect(shop.buy(Helper.undo, 0), isFalse);
      expect(shop.buy(Helper.undo, wallet().dust + 1), isFalse);
      expect(storage.loadWallet().rewindTokens, 2);
      expect(Economy.affordable(Helper.hint, 24), 4);
    });
  });
}
