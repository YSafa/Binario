import 'package:binario/core/daily.dart';
import 'package:binario/core/model.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/economy.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/game_state.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DateTime now;

  /// The server's clock when it differs from the phone's ([now]).
  DateTime? serverNow;
  late FakeDailyService service;
  late MemoryStorage storage;
  late ProviderContainer container;

  ProviderContainer makeContainer() {
    final c = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(storage),
        dailyServiceProvider.overrideWithValue(service),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() {
    now = DateTime.utc(2026, 12, 5, 10);
    serverNow = null;
    service = FakeDailyService(clock: () => serverNow ?? now, name: 'Tester');
    storage = MemoryStorage();
    container = makeContainer();
  });

  DailyController daily() => container.read(dailyProvider.notifier);
  DailyGameController game() =>
      container.read(dailyGameControllerProvider.notifier);
  GameState state() => container.read(dailyGameControllerProvider)!;
  int dust() => container.read(walletProvider).dust;

  /// Fills every empty cell with the solution (one move per cell).
  void solveBoard() {
    final g = state();
    for (final p in g.board.positions) {
      if (g.board[p] != CellSymbol.empty) continue;
      game().tapCell(p);
      if (g.generated.solution[p] == CellSymbol.moon) game().tapCell(p);
    }
  }

  /// The first empty cell of the board.
  CellPosition firstEmpty() =>
      state().board.positions.firstWhere((p) => state().board[p].isEmpty);

  test('opening needs a profile name', () async {
    service = FakeDailyService(clock: () => now);
    container = makeContainer();
    await expectLater(
      daily().open(),
      throwsA(
        isA<DailyException>().having(
          (e) => e.problem,
          'problem',
          DailyProblem.noName,
        ),
      ),
    );
    await service.setProfileName('  Yıldız 7 ');
    expect(await service.profileName(), 'Yıldız 7');
    await daily().open();
    expect(state().isDaily, isTrue);
  });

  test('offline the daily does not open', () async {
    service.offline = true;
    await expectLater(daily().open(), throwsA(isA<DailyException>()));
    expect(container.read(dailyGameControllerProvider), isNull);
  });

  test('open starts today with the clock running', () async {
    final attempt = await daily().open();
    expect(attempt.puzzle.day, DailyDay(2026, 12, 5));
    expect(state().day, DailyDay(2026, 12, 5));
    expect(state().level, 0);
    expect(state().runningSince, now);
  });

  test('the clock stops while the player is away', () async {
    await daily().open();
    now = now.add(const Duration(minutes: 1));
    game().pause();
    now = now.add(const Duration(minutes: 30));
    game().resume();
    now = now.add(const Duration(minutes: 2));
    expect(state().elapsedAt(now), const Duration(minutes: 3));
  });

  test(
    'reopening the same day resumes the board, time and server start',
    () async {
      final first = await daily().open();
      game().tapCell(firstEmpty());
      now = now.add(const Duration(minutes: 2));
      game().pause();
      final board = state().board;
      now = now.add(const Duration(minutes: 5));

      container = makeContainer(); // app restart
      expect(container.read(dailyGameControllerProvider)?.runningSince, isNull);
      final again = await daily().open();
      expect(again.startedAt, first.startedAt);
      expect(state().board, board);
      expect(state().moves, 1);
      expect(state().elapsedAt(now), const Duration(minutes: 2));
      expect(storage.loadDaily().game?.startedAt, first.startedAt);
    },
  );

  test('a play time longer than the time since the start is refused', () async {
    await daily().open();
    final day = daily().today;
    final solution = state().generated.solution;
    await expectLater(
      service.submit(day, board: solution, seconds: 600, moves: 30, helpers: 0),
      throwsA(
        isA<DailyException>().having(
          (e) => e.problem,
          'problem',
          DailyProblem.rejected,
        ),
      ),
    );
  });

  test('only the free helpers of the day, never paid', () async {
    await daily().open();
    final before = container.read(walletProvider);

    expect(game().showHint(), PaidResult.done);
    game().dismissHint();
    expect(game().showHint(), PaidResult.limitReached);

    game().dismissHint();
    for (var i = 0; i < Economy.dailyFreeUndos; i++) {
      game().tapCell(firstEmpty());
      expect(game().undo(), PaidResult.done, reason: 'undo ${i + 1}');
    }
    game().tapCell(firstEmpty());
    expect(game().undo(), PaidResult.limitReached);
    expect(game().rewindToLastCorrect(), PaidResult.limitReached);
    expect(container.read(walletProvider).dust, before.dust);
    expect(container.read(walletProvider).hintTokens, before.hintTokens);
    expect(container.read(walletProvider).undoTokens, before.undoTokens);
  });

  test('restart clears the board but keeps the move counter', () async {
    await daily().open();
    game().tapCell(firstEmpty());
    game().tapCell(firstEmpty());
    game().restart();
    expect(state().board, state().puzzle.initialBoard());
    expect(state().moves, 2);
  });

  test('a win pays 20 dust, starts the streak and sends the result', () async {
    await daily().open();
    final dustBefore = dust();
    now = now.add(const Duration(seconds: 42));
    solveBoard();
    expect(state().isWon, isTrue);
    expect(state().reward.dust, Economy.dailySolveReward);
    expect(dust(), dustBefore + Economy.dailySolveReward);
    expect(daily().streak.count, 1);

    await Future<void>.delayed(Duration.zero); // let the send finish
    final status = container.read(dailyProvider);
    expect(status.lastResult?.result.seconds, 42);
    expect(status.lastResult?.isMe, isTrue);
    expect(status.data.game, isNull);

    // The puzzle cannot be played again; the result comes back instead.
    final again = await daily().open();
    expect(again.result?.result.seconds, 42);
  });

  test('a win does not touch level progress or the saved level', () async {
    storage = MemoryStorage(game: const SavedGame(level: 7, board: 'x'));
    container = makeContainer();
    await daily().open();
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    expect(storage.loadGame()?.level, 7);
    expect(storage.loadProgress().currentLevel, 1);
    expect(storage.loadLevelRecords(), isEmpty);
  });

  test('the 7th streak day adds the week bonus', () async {
    storage = MemoryStorage(
      daily: DailyData(
        streak: DailyStreak(count: 6, lastDay: DailyDay(2026, 12, 4)),
      ),
    );
    container = makeContainer();
    await daily().open();
    solveBoard();
    expect(
      state().reward.dust,
      Economy.dailySolveReward + Economy.dailyWeekBonus,
    );
    expect(daily().streak.count, 7);
  });

  test('offline at the win: the result waits and is sent later', () async {
    await daily().open();
    service.offline = true;
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    var status = container.read(dailyProvider);
    expect(status.sendProblem, DailyProblem.offline);
    expect(status.data.game, isNotNull);

    // After a restart the solved board is still there and shown as won.
    container = makeContainer();
    expect(container.read(dailyGameControllerProvider)?.isWon, isTrue);

    service.offline = false;
    final entry = await daily().submitPending();
    expect(entry, isNotNull);
    status = container.read(dailyProvider);
    expect(status.sendProblem, isNull);
    expect(status.data.game, isNull);
  });

  test('a result too late for its day is dropped', () async {
    await daily().open();
    service.offline = true;
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    service.offline = false;
    now = DateTime.utc(2026, 12, 6, 1, 30); // after the late window
    expect(await daily().submitPending(), isNull);
    final status = container.read(dailyProvider);
    expect(status.sendProblem, DailyProblem.closed);
    expect(status.data.game, isNull);
  });

  test('yesterday\'s top-3 prize is paid once, after the day closed', () async {
    await daily().open();
    solveBoard(); // 0 seconds: first place
    await Future<void>.delayed(Duration.zero);
    expect(container.read(dailyProvider).lastResult?.rank, 1);

    now = DateTime.utc(2026, 12, 6, 0, 30); // late window still open
    expect(await daily().checkPrizes(), isNull);

    now = DateTime.utc(2026, 12, 6, 2);
    final before = dust();
    final prize = await daily().checkPrizes();
    expect(prize?.rank, 1);
    expect(prize?.dust, Economy.dailyPrizes[0]);
    expect(dust(), before + Economy.dailyPrizes[0]);
    expect(await daily().checkPrizes(), isNull);
  });

  test('a phone clock set ahead cannot claim a day still open', () async {
    await daily().open();
    solveBoard(); // first place so far
    await Future<void>.delayed(Duration.zero);

    // The phone says Dec 6, but the server is still on Dec 5.
    serverNow = DateTime.utc(2026, 12, 5, 12);
    now = DateTime.utc(2026, 12, 6, 2);
    final before = dust();
    expect(await daily().checkPrizes(), isNull);
    expect(dust(), before);
    expect(container.read(dailyProvider).data.prizesCheckedDay, isNull);

    // Once the day really ended, the prize comes.
    serverNow = null;
    expect((await daily().checkPrizes())?.rank, 1);
  });

  test('no prize without a top-3 place, and it is not asked again', () async {
    now = DateTime.utc(2026, 12, 6, 2);
    final before = dust();
    expect(await daily().checkPrizes(), isNull);
    expect(container.read(dailyProvider).data.prizesCheckedDay, '2026-12-05');
    expect(dust(), before);
  });

  test('a freeze costs 150 dust, at most two held', () async {
    final before = dust();
    expect(daily().streak.freezes, 1);
    expect(daily().buyFreeze(), isTrue);
    expect(daily().streak.freezes, 2);
    expect(dust(), before - Economy.freezePrice);
    expect(daily().buyFreeze(), isFalse);
    expect(dust(), before - Economy.freezePrice);
  });

  test('a freeze needs enough dust', () {
    storage = MemoryStorage(wallet: const Wallet(dust: 100));
    container = makeContainer();
    expect(daily().buyFreeze(), isFalse);
    expect(daily().streak.freezes, 1);
  });

  test('leaderboard lists the top and the player', () async {
    await daily().open();
    now = now.add(const Duration(hours: 1));
    solveBoard(); // an hour: last place
    await Future<void>.delayed(Duration.zero);
    final board = await daily().leaderboard(daily().today);
    // Fewer players than the leaderboard's length: all of them are listed.
    expect(board.players, lessThan(DailyRules.leaderboardTop));
    expect(board.top, hasLength(board.players));
    expect(board.top.last.isMe, isTrue);
    expect(board.me?.rank, board.players);
    expect(board.me?.name, 'Tester');
    final short = await daily().leaderboard(
      daily().today,
      top: DailyRules.winBoxTop,
    );
    expect(short.top.map((e) => e.rank), [1, 2, 3, 4, 5]);
    expect((await service.myEntry(daily().today))?.rank, board.players);
  });

  group('one daily per phone and day', () {
    Matcher playedOnDevice() => throwsA(
      isA<DailyException>().having(
        (e) => e.problem,
        'problem',
        DailyProblem.playedOnDevice,
      ),
    );

    test('switching to an older profile after playing locks today', () async {
      await daily().open();
      solveBoard();
      await Future<void>.delayed(Duration.zero);
      service.linkSwitchesTo = (name: 'Eski', streak: DailyStreak.initial);
      expect(await daily().linkGooglePlay(), isTrue);
      expect(daily().lockedToday, isTrue);
      await expectLater(daily().open(), playedOnDevice());
      // The lock is saved and ends with the day.
      expect(storage.loadDaily().lockedDay, daily().today.key);
      now = now.add(const Duration(days: 1));
      expect(daily().lockedToday, isFalse);
      await daily().open();
    });

    test('unlinking or deleting after playing locks today too', () async {
      await daily().open();
      await daily().unlinkGooglePlay();
      expect(daily().lockedToday, isTrue);
      await expectLater(daily().open(), playedOnDevice());
    });

    test('switching before playing today locks nothing', () async {
      service.linkSwitchesTo = (name: 'Eski', streak: DailyStreak.initial);
      expect(await daily().linkGooglePlay(), isTrue);
      expect(daily().lockedToday, isFalse);
      await daily().open();
    });

    test('deleting the account after playing locks today', () async {
      await daily().open();
      await daily().deleteAccount();
      expect(daily().lockedToday, isTrue);
    });
  });

  test('the streak is copied to the profile after a solve', () async {
    await daily().open();
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    expect((await service.loadStreak())?.count, 1);
  });

  test('linking keeps this phone\'s streak and profile', () async {
    await daily().open();
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    expect(await daily().linkGooglePlay(), isFalse);
    expect(await daily().isLinkedToGooglePlay(), isTrue);
    expect(daily().streak.count, 1);
    expect(await service.profileName(), 'Tester');
  });

  test('linking to an older profile takes over its name and streak', () async {
    await daily().open();
    game().tapCell(firstEmpty());
    service.linkSwitchesTo = (
      name: 'Eski Telefon',
      streak: DailyStreak(count: 9, lastDay: DailyDay(2026, 12, 4)),
    );
    expect(await daily().linkGooglePlay(), isTrue);
    expect(daily().streak.count, 9);
    expect(await service.profileName(), 'Eski Telefon');
    // This phone's unfinished daily belonged to the other profile.
    expect(container.read(dailyProvider).data.game, isNull);
    expect(container.read(dailyGameControllerProvider), isNull);
  });

  test('a failed link changes nothing', () async {
    service.linkFails = true;
    await expectLater(
      daily().linkGooglePlay(),
      throwsA(
        isA<DailyException>().having(
          (e) => e.problem,
          'problem',
          DailyProblem.linkFailed,
        ),
      ),
    );
    expect(await daily().isLinkedToGooglePlay(), isFalse);
  });

  test('deleting the account clears the daily data, not the levels', () async {
    storage = MemoryStorage(
      progress: const Progress(currentLevel: 12),
      wallet: const Wallet(dust: 500),
    );
    container = makeContainer();
    await daily().open();
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    expect(daily().buyFreeze(), isTrue);

    await daily().deleteAccount();
    expect(daily().streak, DailyStreak.initial);
    expect(storage.loadDaily().streak, DailyStreak.initial);
    expect(await service.profileName(), isNull);
    expect(await service.loadStreak(), isNull);
    expect(storage.loadProgress().currentLevel, 12);
    expect(container.read(walletProvider).dust, greaterThan(0));
  });

  test('deleting the account offline fails and keeps everything', () async {
    await daily().open();
    solveBoard();
    await Future<void>.delayed(Duration.zero);
    service.offline = true;
    await expectLater(daily().deleteAccount(), throwsA(isA<DailyException>()));
    expect(daily().streak.count, 1);
  });
}

extension on CellSymbol {
  bool get isEmpty => this == CellSymbol.empty;
}
