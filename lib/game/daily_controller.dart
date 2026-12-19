import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/daily.dart';
import '../core/daily_puzzles.dart';
import '../core/difficulty.dart';
import '../core/generator.dart';
import '../core/logic_solver.dart';
import '../core/model.dart';
import '../core/rules.dart';
import '../storage/game_storage.dart';
import 'daily_service.dart';
import 'economy.dart';
import 'game_controller.dart';
import 'game_state.dart';
import 'level_board.dart';
import 'progress.dart';
import 'wallet.dart';

/// The server behind the daily puzzle. [FakeDailyService] until the
/// Firebase one is plugged in on Android.
final dailyServiceProvider = Provider<DailyService>(
  (ref) => FakeDailyService(clock: ref.watch(clockProvider)),
);

/// Daily-puzzle data outside the board: streak, sending the result, prizes.
final dailyProvider = NotifierProvider<DailyController, DailyStatus>(
  DailyController.new,
);

/// The daily puzzle being played, with the daily rules (see
/// [DailyGameController]); `null` when there is none.
final dailyGameControllerProvider =
    NotifierProvider<DailyGameController, GameState?>(DailyGameController.new);

/// A prize the player won on a day's leaderboard.
class DailyPrize {
  const DailyPrize({required this.day, required this.rank, required this.dust});

  final DailyDay day;

  /// 1, 2 or 3.
  final int rank;

  final int dust;
}

/// What [DailyController] shows: the saved data plus the state of sending
/// the result.
class DailyStatus {
  const DailyStatus({
    required this.data,
    this.sending = false,
    this.sendProblem,
    this.lastResult,
    this.resultDay,
    this.infoDay,
    this.difficulty,
  });

  /// Streak, unfinished daily and prize bookkeeping (saved on the phone).
  final DailyData data;

  /// Whether a solved daily is being sent right now.
  final bool sending;

  /// Why the last attempt to send failed; `null` after a success.
  final DailyProblem? sendProblem;

  /// The player's latest known row (after sending, opening a solved day or
  /// [DailyController.refresh]), for the day [resultDay].
  final DailyEntry? lastResult;

  /// The day of [lastResult].
  final DailyDay? resultDay;

  /// The day [difficulty] belongs to.
  final DailyDay? infoDay;

  /// The difficulty of the puzzle of [infoDay], once looked up.
  final DailyDifficulty? difficulty;

  /// The player's row for [day], if known.
  DailyEntry? resultOf(DailyDay day) => resultDay == day ? lastResult : null;

  /// The difficulty of [day]'s puzzle, if known.
  DailyDifficulty? difficultyOf(DailyDay day) =>
      infoDay == day ? difficulty : null;

  DailyStatus copyWith({
    DailyData? data,
    bool? sending,
    DailyProblem? sendProblem,
    bool clearProblem = false,
    DailyEntry? lastResult,
    DailyDay? resultDay,
    DailyDay? infoDay,
    DailyDifficulty? difficulty,
  }) => DailyStatus(
    data: data ?? this.data,
    sending: sending ?? this.sending,
    sendProblem: clearProblem ? null : (sendProblem ?? this.sendProblem),
    lastResult: lastResult ?? this.lastResult,
    resultDay: resultDay ?? this.resultDay,
    infoDay: infoDay ?? this.infoDay,
    difficulty: difficulty ?? this.difficulty,
  );
}

/// Keeps the daily streak and its freezes, opens the day's attempt, sends the
/// result (again later if the first try fails) and pays the daily rewards:
/// the solve, completed streak weeks and the top-3 prizes of the day before.
class DailyController extends Notifier<DailyStatus> {
  @override
  DailyStatus build() =>
      DailyStatus(data: ref.read(storageProvider).loadDaily());

  DailyService get _service => ref.read(dailyServiceProvider);

  DateTime _now() => ref.read(clockProvider)();

  /// Today's daily day (UTC).
  DailyDay get today => DailyDay.of(_now());

  /// The streak as it stands today (missed days use up freezes).
  DailyStreak get streak => state.data.streak.settle(today);

  void _saveData(DailyData data) {
    state = state.copyWith(data: data);
    ref.read(storageProvider).saveDaily(data);
  }

  /// Opens today's attempt: starts it on the server (the clock starts with
  /// the first open) and, unless it was already solved, starts or resumes it
  /// in [dailyGameControllerProvider]. Throws [DailyException].
  Future<DailyAttempt> open() async {
    if (lockedToday) {
      throw const DailyException(DailyProblem.playedOnDevice);
    }
    final attempt = await _service.start(today);
    if (state.data.playedDay != today.key) {
      _saveData(state.data.copyWith(playedDay: today.key));
    }
    if (attempt.result != null) {
      state = state.copyWith(
        lastResult: attempt.result,
        resultDay: attempt.puzzle.day,
      );
      final saved = state.data.game;
      if (saved != null && _dayOf(saved) == attempt.puzzle.day) {
        _saveData(state.data.copyWith(clearGame: true));
      }
      return attempt;
    }
    state = state.copyWith(
      infoDay: attempt.puzzle.day,
      difficulty: attempt.puzzle.difficulty,
    );
    ref.read(dailyGameControllerProvider.notifier).begin(attempt);
    return attempt;
  }

  /// Brings the menu's daily info up to date: sends a waiting result, then
  /// looks up today's difficulty and the player's row. Failures (offline)
  /// are ignored; the menu just shows less.
  Future<void> refresh() async {
    final day = today;
    await submitPending();
    try {
      final puzzle = await _service.puzzle(day);
      state = state.copyWith(infoDay: day, difficulty: puzzle.difficulty);
    } on Object {
      // Offline, or not released yet.
    }
    try {
      await checkToday();
    } on Object {
      // Offline.
    }
  }

  /// Asks the server for the player's row of today (before deciding what
  /// the daily button opens). Throws [DailyException] (offline).
  Future<DailyEntry?> checkToday() async {
    final day = today;
    final me = await _service.myEntry(day);
    if (me != null) state = state.copyWith(lastResult: me, resultDay: day);
    return me;
  }

  /// Whether today's daily is closed to this phone's current profile
  /// because the phone already played it with another one.
  bool get lockedToday => state.data.lockedDay == today.key;

  /// Called whenever the phone switches to another profile: if today's
  /// daily was already opened here, the new profile may not play it.
  DailyData _lockedIfPlayed(DailyData data) => state.data.playedDay == today.key
      ? data.copyWith(lockedDay: today.key)
      : data;

  /// The player's profile name, or `null` before one was chosen. Throws
  /// [DailyException] (offline).
  Future<String?> profileName() => _service.profileName();

  /// Sets the profile name. Throws [DailyException] (offline) or
  /// [ArgumentError] (a name that breaks [DailyRules.isValidName]).
  Future<void> setProfileName(String name) async {
    await _service.setProfileName(name);
    // The level leaderboard shows the new name (or the player for the
    // first time, now that they have one).
    await submitBestLevel(
      ref.read(levelBoardServiceProvider),
      ref.read(progressProvider),
    );
  }

  /// Keeps a copy of the streak with the profile (for a new phone). Best
  /// effort: offline or without a profile it is simply skipped.
  void _syncStreak() {
    unawaited(_service.saveStreak(state.data.streak).catchError((Object _) {}));
  }

  /// Whether the profile is linked to Google Play.
  Future<bool> isLinkedToGooglePlay() => _service.isLinkedToGooglePlay();

  /// Links the profile to Google Play. When that Google Play account
  /// already had a profile, the app switches to it and takes over its saved
  /// streak (and forgets this phone's unsent daily). Returns whether it
  /// switched. Throws [DailyException].
  Future<bool> linkGooglePlay() async {
    final switched = await _service.linkGooglePlay();
    if (switched) {
      final saved = await _service.loadStreak().catchError((Object _) => null);
      _saveData(
        _lockedIfPlayed(
          DailyData(
            streak: saved ?? state.data.streak,
            prizesCheckedDay: state.data.prizesCheckedDay,
            playedDay: state.data.playedDay,
            lockedDay: state.data.lockedDay,
          ),
        ),
      );
      state = DailyStatus(data: state.data);
      ref.invalidate(dailyGameControllerProvider);
    } else {
      _syncStreak();
    }
    return switched;
  }

  /// Unlinks the phone from Google Play (see [DailyService.unlinkGooglePlay]).
  /// The daily data on the phone stays. Throws [DailyException] (offline).
  Future<void> unlinkGooglePlay() async {
    await _service.unlinkGooglePlay();
    _saveData(_lockedIfPlayed(state.data));
    // The old profile's row and result no longer apply.
    state = DailyStatus(data: state.data);
  }

  /// Deletes the account on the server and the daily data on the phone
  /// (streak, freezes, unfinished daily). Level progress and star dust stay.
  /// Throws [DailyException].
  Future<void> deleteAccount() async {
    await _service.deleteAccount();
    _saveData(
      _lockedIfPlayed(
        DailyData(
          playedDay: state.data.playedDay,
          lockedDay: state.data.lockedDay,
        ),
      ),
    );
    state = DailyStatus(data: state.data);
    ref.invalidate(dailyGameControllerProvider);
  }

  /// Records the solve of [day] in the streak and pays its reward (the solve
  /// and, when it completes a streak week, the week bonus). A day already
  /// solved earns nothing.
  Reward recordSolve(DailyDay day) {
    final solve = state.data.streak.solve(day);
    if (solve.repeated) return Reward.none;
    final reward = Reward(
      dust:
          Economy.dailySolveReward +
          (solve.weekCompleted ? Economy.dailyWeekBonus : 0),
    );
    ref.read(walletProvider.notifier).add(reward);
    _saveData(state.data.copyWith(streak: solve.streak));
    _syncStreak();
    return reward;
  }

  /// Saves the unfinished (or solved, not yet sent) daily game.
  void saveGame(SavedDaily game) => _saveData(state.data.copyWith(game: game));

  /// Sends the saved daily if it is solved and not sent yet. Returns the
  /// player's row, or `null` if there was nothing to send or it failed (see
  /// [DailyStatus.sendProblem]; it is tried again on the next call).
  Future<DailyEntry?> submitPending() async {
    final saved = state.data.game;
    if (saved == null || state.sending) return null;
    final DailyPuzzle puzzle;
    final Board board;
    try {
      puzzle = DailyPuzzle.fromJson(saved.puzzle);
      board = Board.fromRows(saved.board.split('\n'));
    } on Object {
      _saveData(state.data.copyWith(clearGame: true));
      return null;
    }
    if (!isSolved(puzzle.puzzle, board)) return null;
    state = state.copyWith(sending: true, clearProblem: true);
    try {
      final entry = await _service.submit(
        puzzle.day,
        board: board,
        seconds: saved.elapsed.inSeconds,
        moves: saved.moves,
        helpers: saved.hintsUsed + saved.undosUsed,
      );
      state = state.copyWith(
        sending: false,
        lastResult: entry,
        resultDay: puzzle.day,
      );
      _saveData(state.data.copyWith(clearGame: true));
      return entry;
    } on DailyException catch (e) {
      state = state.copyWith(sending: false, sendProblem: e.problem);
      // A closed day or a refused board can never be sent: drop it.
      if (e.problem == DailyProblem.closed ||
          e.problem == DailyProblem.rejected) {
        _saveData(state.data.copyWith(clearGame: true));
      }
      return null;
    } on Object {
      state = state.copyWith(sending: false, sendProblem: DailyProblem.offline);
      return null;
    }
  }

  /// Once yesterday's leaderboard is final, looks it up (once) and pays the
  /// player's prize if they placed in the top 3. `null` when there is no
  /// prize, it is too early, or it was already checked; offline it is tried
  /// again on the next call.
  Future<DailyPrize?> checkPrizes() async {
    final yesterday = today.previous;
    if (state.data.prizesCheckedDay == yesterday.key) return null;
    if (yesterday.acceptsResultAt(_now())) return null;
    final DailyEntry? mine;
    try {
      // The phone's clock could be set ahead to claim a day that is still
      // open: only once the server hands out today's puzzle has "yesterday"
      // really ended there.
      await _service.puzzle(today);
      mine = await _service.myEntry(yesterday);
    } on Object {
      return null;
    }
    if (state.data.prizesCheckedDay == yesterday.key) return null;
    _saveData(state.data.copyWith(prizesCheckedDay: yesterday.key));
    final rank = mine?.rank;
    if (rank == null || rank > Economy.dailyPrizes.length) return null;
    final dust = Economy.dailyPrizes[rank - 1];
    ref.read(walletProvider.notifier).add(Reward(dust: dust));
    return DailyPrize(day: yesterday, rank: rank, dust: dust);
  }

  /// Buys one streak freeze for [Economy.freezePrice] dust. `false` when the
  /// player already holds the most freezes or has too little dust.
  bool buyFreeze() {
    final current = streak;
    if (!current.canAddFreeze) return false;
    if (!ref
        .read(walletProvider.notifier)
        .pay(const Cost.dust(Economy.freezePrice))) {
      return false;
    }
    _saveData(state.data.copyWith(streak: current.withFreezeAdded()));
    _syncStreak();
    return true;
  }

  /// The leaderboard of [day] with its best [top] rows. Throws
  /// [DailyException].
  Future<DailyLeaderboard> leaderboard(
    DailyDay day, {
    int top = DailyRules.leaderboardTop,
  }) => _service.leaderboard(day, top: top);

  /// The day of a saved daily, or `null` if it is corrupt.
  static DailyDay? _dayOf(SavedDaily saved) {
    try {
      return DailyDay.parse(saved.puzzle['day']! as String);
    } on Object {
      return null;
    }
  }
}

/// Plays a daily puzzle with the daily rules on top of [GameController]:
///
/// * helpers are only the free ones of the day ([Economy.dailyFreeHints]
///   hints and [Economy.dailyFreeUndos] undos); no tokens, no dust, no
///   "Hatasız";
/// * the clock stops while the player is away, as in a level; the server
///   only checks it is not longer than the time since the start;
/// * "restart" clears the board but not the move counter (moves break ties
///   on the leaderboard);
/// * a win pays the daily reward, updates the streak and sends the result;
///   level progress, records and ads are not touched;
/// * it is saved apart from the unfinished level, so both can wait.
class DailyGameController extends GameController {
  DailyPuzzle? _daily;

  /// When the server started the attempt (saved with the game).
  DateTime? _startedAt;

  /// The difficulty of the daily being played.
  DailyDifficulty? get difficulty => _daily?.difficulty;

  /// Restores the saved daily with the clock paused, like a level.
  @override
  GameState? build() {
    final saved = ref.read(dailyProvider).data.game;
    if (saved == null) return null;
    try {
      return _restore(saved);
    } on Object {
      return null;
    }
  }

  /// Starts [attempt]'s puzzle, or resumes the saved game of the same day,
  /// with the clock running.
  void begin(DailyAttempt attempt) {
    final saved = ref.read(dailyProvider).data.game;
    if (saved != null) {
      try {
        final restored = _restore(saved, startedAt: attempt.startedAt);
        if (restored.day == attempt.puzzle.day) {
          publish(
            restored.isWon ? restored : restored.copyWith(runningSince: now()),
          );
          return;
        }
      } on Object {
        // Corrupt or another day's save: start afresh below.
      }
    }
    _daily = attempt.puzzle;
    _startedAt = attempt.startedAt;
    publish(
      GameState(
        level: 0,
        isChallenge: false,
        generated: _generated(attempt.puzzle),
        board: attempt.puzzle.puzzle.initialBoard(),
        runningSince: now(),
        day: attempt.puzzle.day,
      ),
    );
  }

  @override
  void startLevel(int level, {GeneratedPuzzle? generated}) =>
      throw UnsupportedError('Daily puzzles start with begin()');

  @override
  Cost? helperCost(Helper helper, GameState game) => switch (helper) {
    Helper.hint when game.hintsUsed < Economy.dailyFreeHints => Cost.free,
    Helper.undo when game.undosUsed < Economy.dailyFreeUndos => Cost.free,
    _ => null,
  };

  @override
  bool pay(Cost cost, Helper helper) => cost.kind == CostKind.free;

  @override
  bool get restartResetsMoves => false;

  /// No rewarded ad on the daily win screen.
  @override
  int doubleReward() => 0;

  @override
  GameState onWin(GameState won, CellPosition? tappedCell) {
    final reward = ref.read(dailyProvider.notifier).recordSolve(won.day!);
    return won.copyWith(
      elapsedBefore: won.elapsedAt(now()),
      runningSince: null,
      lastMove: tappedCell,
      reward: reward,
    );
  }

  @override
  void publish(GameState game) {
    super.publish(game);
    if (game.isWon) unawaited(ref.read(dailyProvider.notifier).submitPending());
  }

  @override
  void save(GameState game) {
    final daily = _daily;
    final startedAt = _startedAt;
    if (daily == null || startedAt == null) return;
    ref
        .read(dailyProvider.notifier)
        .saveGame(
          SavedDaily(
            puzzle: daily.toPublicJson(),
            startedAt: startedAt,
            board: game.board.toString(),
            history: [for (final b in game.history) b.toString()],
            elapsed: game.elapsedAt(now()),
            hintsUsed: game.hintsUsed,
            moves: game.moves,
            undosUsed: game.undosUsed,
          ),
        );
  }

  /// Rebuilds a daily from [saved] with the clock paused; [startedAt] (from
  /// the server) wins over the saved start time. Throws if the save is
  /// corrupt.
  GameState _restore(SavedDaily saved, {DateTime? startedAt}) {
    final daily = DailyPuzzle.fromJson(saved.puzzle);
    final puzzle = daily.puzzle;
    Board parse(String text) {
      final board = Board.fromRows(text.split('\n'));
      final fits =
          board.size == puzzle.size &&
          puzzle.givens.entries.every((e) => board[e.key] == e.value);
      if (!fits) throw const FormatException('Save does not match puzzle');
      return board;
    }

    _daily = daily;
    _startedAt = startedAt ?? saved.startedAt;
    return GameState(
      level: 0,
      isChallenge: false,
      generated: _generated(daily),
      board: parse(saved.board),
      history: [for (final b in saved.history) parse(b)],
      hintsUsed: saved.hintsUsed,
      undosUsed: saved.undosUsed,
      moves: saved.moves,
      elapsedBefore: saved.elapsed,
      day: daily.day,
    );
  }

  /// The puzzle with its solution, which the solver finds (every daily has
  /// exactly one, reachable by logic), for hints and the win check.
  static GeneratedPuzzle _generated(DailyPuzzle daily) {
    final solved = solve(daily.puzzle);
    if (solved.status != SolveStatus.solved) {
      throw StateError('Daily ${daily.day} cannot be solved by logic');
    }
    return GeneratedPuzzle(
      seed: 0,
      puzzle: daily.puzzle,
      solution: solved.board,
      difficulty: DifficultyScore.fromSolve(solved),
    );
  }
}
