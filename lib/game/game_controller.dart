import 'dart:isolate';

import 'package:flutter/foundation.dart' show protected;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/generator.dart';
import '../core/levels.dart';
import '../core/model.dart';
import '../storage/game_storage.dart';
import 'ads.dart';
import 'game_state.dart';
import 'economy.dart';
import 'hints.dart';
import 'level_records.dart';
import 'progress.dart';
import 'wallet.dart';

/// Builds the puzzle for a level number. A provider so tests can swap in
/// hand-made puzzles.
final levelGeneratorProvider = Provider<GeneratedPuzzle Function(int level)>(
  (ref) => generateLevel,
);

/// Builds the puzzle for a level without blocking the UI: the real
/// generator runs on a background isolate (a level can take tens of
/// milliseconds on a phone), a test generator runs directly.
final levelLoaderProvider = Provider<Future<GeneratedPuzzle> Function(int)>((
  ref,
) {
  final generate = ref.watch(levelGeneratorProvider);
  if (identical(generate, generateLevel)) {
    return (level) => Isolate.run(() => generateLevel(level));
  }
  return (level) async => generate(level);
});

/// The current time. A provider so tests can control the clock.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// What a paid action (undo, hint, "Hatasız") did, so the screen can tell
/// the player.
enum PaidResult {
  /// Done (and paid, if it was not free).
  done,

  /// "Hatasız" was pressed again without a new move; nothing was paid.
  alreadyChecked,

  /// Not done: the player has too little dust.
  notEnoughDust,

  /// "Hatasız" was paid but the board had no mistake, so nothing changed.
  noMistakes,

  /// Nothing to do (no undo step, no hint, level won); nothing was paid.
  unavailable,

  /// Not done: this game allows no more of that helper (daily puzzle).
  limitReached,
}

/// The level currently being played, or `null` when there is none.
final gameControllerProvider = NotifierProvider<GameController, GameState?>(
  GameController.new,
);

/// Owns the [GameState] of the level in progress and applies player actions:
/// moves, undo, hints and the play clock. Every change is saved, so an
/// unfinished level survives an app restart.
class GameController extends Notifier<GameState?> {
  /// Restores the saved unfinished level (with the clock paused), if any.
  @override
  GameState? build() {
    final storage = ref.read(storageProvider);
    final saved = storage.loadGame();
    if (saved == null) return null;
    final restored = _restore(saved);
    if (restored == null) storage.clearGame();
    return restored;
  }

  /// The current time (see [clockProvider]).
  @protected
  DateTime now() => ref.read(clockProvider)();

  /// Starts level [level] from its initial board, with the clock running.
  /// [generated] is the level's puzzle when it was already built (see
  /// [levelLoaderProvider]); otherwise it is generated here.
  void startLevel(int level, {GeneratedPuzzle? generated}) {
    generated ??= ref.read(levelGeneratorProvider)(level);
    publish(
      GameState(
        level: level,
        isChallenge: levelInfo(level).isChallenge,
        generated: generated,
        board: generated.puzzle.initialBoard(),
        runningSince: now(),
      ),
    );
  }

  /// Cycles the cell at [pos] (empty -> star -> moon -> empty), or the other
  /// way round when [reverse] is true (right click). Locked cells and
  /// finished levels are ignored.
  ///
  /// Consecutive taps on the same cell form a single move: they share one
  /// undo step and count once. Cycling the cell back to where that move
  /// started cancels the move altogether.
  void tapCell(CellPosition pos, {bool reverse = false}) {
    final game = state;
    if (game == null || game.isWon || game.puzzle.isLocked(pos)) return;
    final current = game.board[pos];
    final next = reverse
        ? previousSymbolOnTap(current)
        : nextSymbolOnTap(current);
    final board = game.puzzle.place(game.board, pos, next);
    final continuing = game.lastMove == pos && game.history.isNotEmpty;
    if (continuing && board == game.history.last) {
      publish(
        game.copyWith(
          board: board,
          history: game.history.sublist(0, game.history.length - 1),
          moves: game.moves > 0 ? game.moves - 1 : 0,
          clearHint: true,
        ),
      );
      return;
    }
    _move(game, board, tappedCell: pos, continuing: continuing);
  }

  /// Restores the board before the last move. The first undos of a level
  /// are free, then an undo token or dust pays for it (see [Economy]).
  PaidResult undo() {
    final game = state;
    if (game == null || !game.canUndo) return PaidResult.unavailable;
    final cost = helperCost(Helper.undo, game);
    if (cost == null) return PaidResult.limitReached;
    if (!pay(cost, Helper.undo)) return PaidResult.notEnoughDust;
    publish(
      game.copyWith(
        board: game.history.last,
        history: game.history.sublist(0, game.history.length - 1),
        moves: game.moves > 0 ? game.moves - 1 : 0,
        undosUsed: game.undosUsed + 1,
        clearHint: true,
      ),
    );
    return PaidResult.done;
  }

  /// "Hatasız": goes back to the most recent board in the undo history whose
  /// filled cells are all correct, as if undo were pressed that many times
  /// (the later boards are dropped and the move counter goes down by the
  /// same number of steps).
  ///
  /// Available whenever there is something to undo and always paid (a
  /// Hatasız token, else dust), also when the board has no mistake (then it
  /// stays as it is and [PaidResult.noMistakes] is returned). Otherwise the
  /// button itself would tell for free whether the board is still correct.
  ///
  /// Pressing it again before any new move returns
  /// [PaidResult.alreadyChecked] and costs nothing: that board was already
  /// checked.
  PaidResult rewindToLastCorrect() {
    final game = state;
    if (game == null || !game.canUndo) return PaidResult.unavailable;
    if (game.checkedBoard == game.board) return PaidResult.alreadyChecked;
    final cost = helperCost(Helper.rewind, game);
    if (cost == null) return PaidResult.limitReached;
    if (!pay(cost, Helper.rewind)) return PaidResult.notEnoughDust;
    if (!game.hasWrongCells) {
      publish(game.copyWith(checkedBoard: game.board));
      return PaidResult.noMistakes;
    }
    final index = game.history.lastIndexWhere(game.isCorrectSoFar);
    if (index < 0) {
      // Cannot happen (the first board is always correct); refund anyway.
      if (cost.kind == CostKind.dust) {
        ref
            .read(walletProvider.notifier)
            .add(const Reward(dust: Economy.rewindPrice));
      }
      return PaidResult.unavailable;
    }
    final steps = game.history.length - index;
    publish(
      game.copyWith(
        checkedBoard: game.history[index],
        board: game.history[index],
        history: game.history.sublist(0, index),
        moves: game.moves > steps ? game.moves - steps : 0,
        clearHint: true,
      ),
    );
    return PaidResult.done;
  }

  /// Puts the level back to its initial board and the move counter to zero.
  /// The board can still be brought back with undo; the clock keeps running.
  void restart() {
    final game = state;
    if (game == null || game.isWon) return;
    final initial = game.puzzle.initialBoard();
    if (game.board == initial) return;
    publish(
      game.copyWith(
        board: initial,
        history: [...game.history, game.board],
        moves: restartResetsMoves ? 0 : game.moves,
        clearHint: true,
      ),
    );
  }

  /// Looks for a hint (mistakes first, then the next logical step) and shows
  /// it. The first hint of a level is free, then a hint token or dust pays
  /// for it. Nothing is charged when there is no hint to give.
  PaidResult showHint() {
    final game = state;
    if (game == null || game.isWon || game.hint != null) {
      return PaidResult.unavailable;
    }
    final hint = findHint(game.generated, game.board);
    if (hint == null) return PaidResult.unavailable;
    final cost = helperCost(Helper.hint, game);
    if (cost == null) return PaidResult.limitReached;
    if (!pay(cost, Helper.hint)) return PaidResult.notEnoughDust;
    publish(game.copyWith(hint: hint, hintsUsed: game.hintsUsed + 1));
    return PaidResult.done;
  }

  /// Performs the move the current hint suggests (place the forced symbol or
  /// clear a wrong cell) and hides the hint.
  void applyHint() {
    final game = state;
    final hint = game?.hint;
    if (game == null || hint == null || !hint.canApply) return;
    _move(game, game.puzzle.place(game.board, hint.target!, hint.symbol!));
  }

  /// Hides the current hint.
  void dismissHint() {
    final game = state;
    if (game?.hint == null) return;
    publish(game!.copyWith(clearHint: true));
  }

  /// Stops the clock (app in background, screen left).
  void pause() {
    final game = state;
    if (game == null || game.runningSince == null) return;
    publish(
      game.copyWith(elapsedBefore: game.elapsedAt(now()), runningSince: null),
    );
  }

  /// Restarts the clock unless the level is already won.
  void resume() {
    final game = state;
    if (game == null || game.isWon || game.runningSince != null) return;
    publish(game.copyWith(runningSince: now()));
  }

  /// Applies a new board as a move: a new undoable step, or — when
  /// [continuing] the move on [tappedCell] — an update of the current one.
  /// Stops the clock and records progress when it solves the level.
  void _move(
    GameState game,
    Board board, {
    CellPosition? tappedCell,
    bool continuing = false,
  }) {
    var next = game.copyWith(
      board: board,
      history: continuing ? game.history : [...game.history, game.board],
      moves: continuing ? game.moves : game.moves + 1,
      lastMove: tappedCell,
      clearHint: true,
    );
    if (next.isWon) next = onWin(next, tappedCell);
    publish(next);
  }

  /// How the next use of [helper] in [game] is paid, or `null` when this
  /// game allows no more of it. Levels: the free ones first, then a token,
  /// then dust (see [Economy]).
  @protected
  Cost? helperCost(Helper helper, GameState game) {
    final wallet = ref.read(walletProvider);
    return switch (helper) {
      Helper.undo => Economy.undoCost(game.undosUsed, wallet),
      Helper.hint => Economy.hintCost(game.hintsUsed, wallet),
      Helper.rewind => Economy.rewindCost(wallet),
    };
  }

  /// Whether [game] still allows [helper] at all (levels always do, the
  /// daily puzzle only its free ones). Paying may still fail.
  bool canUse(Helper helper, GameState game) =>
      helperCost(helper, game) != null;

  /// Pays [cost] for [helper] from the wallet; `false` when it is too little.
  @protected
  bool pay(Cost cost, Helper helper) =>
      ref.read(walletProvider.notifier).pay(cost, helper: helper);

  /// Whether "restart" also sets the move counter back to zero.
  @protected
  bool get restartResetsMoves => true;

  /// Called when a move made [won] a solved board; returns the state to
  /// publish. Levels: stop the clock, pay the reward and record progress,
  /// records and the solve for the ad rules.
  @protected
  GameState onWin(GameState won, CellPosition? tappedCell) {
    // Records are per level: only beating an earlier solve of this same
    // level counts (a first solve has nothing to beat).
    final before = ref.read(levelRecordsProvider)[won.level];
    final time = won.elapsedAt(now());
    final reward = Economy.rewardFor(
      level: won.level,
      firstSolve: won.level >= ref.read(progressProvider).currentLevel,
      challenge: won.isChallenge,
      hintsUsed: won.hintsUsed,
    );
    ref.read(walletProvider.notifier).add(reward);
    final next = won.copyWith(
      elapsedBefore: time,
      runningSince: null,
      lastMove: tappedCell,
      newMoveRecord: before != null && won.moves < before.fewestMoves,
      newTimeRecord:
          before != null && time.inSeconds < before.bestTime.inSeconds,
      reward: reward,
    );
    ref
        .read(levelRecordsProvider.notifier)
        .recordSolve(
          won.level,
          time: time,
          moves: next.moves,
          hints: next.hintsUsed,
        );
    ref
        .read(progressProvider.notifier)
        .levelCompleted(
          won.level,
          time: time,
          hints: next.hintsUsed,
          moves: next.moves,
        );
    ref.read(adsProvider.notifier).recordSolve();
    return next;
  }

  /// Doubles the dust the win of the current level earned, after the player
  /// watched a rewarded ad on the win screen. Works once per win; returns
  /// the extra dust (0 when there was nothing to double).
  int doubleReward() {
    final game = state;
    if (game == null || !game.isWon || game.rewardDoubled) return 0;
    final extra = game.reward.dust;
    if (extra == 0) return 0;
    ref.read(walletProvider.notifier).add(Reward(dust: extra));
    state = game.copyWith(
      reward: Reward(
        dust: extra * 2,
        hintTokens: game.reward.hintTokens,
        undoTokens: game.reward.undoTokens,
      ),
      rewardDoubled: true,
      lastMove: game.lastMove,
    );
    return extra;
  }

  /// Publishes [game] and saves it.
  @protected
  void publish(GameState game) {
    state = game;
    save(game);
  }

  /// Saves [game]. Levels: the save is cleared once the level is won.
  @protected
  void save(GameState game) {
    final storage = ref.read(storageProvider);
    if (game.isWon) {
      storage.clearGame();
    } else {
      storage.saveGame(
        SavedGame(
          level: game.level,
          board: game.board.toString(),
          history: [for (final b in game.history) b.toString()],
          elapsed: game.elapsedAt(now()),
          hintsUsed: game.hintsUsed,
          moves: game.moves,
          undosUsed: game.undosUsed,
        ),
      );
    }
  }

  /// Rebuilds a game from [saved]; `null` if the save no longer matches the
  /// level (e.g. the generator changed) or is corrupt.
  GameState? _restore(SavedGame saved) {
    try {
      final generated = ref.read(levelGeneratorProvider)(saved.level);
      final puzzle = generated.puzzle;
      Board parse(String text) {
        final board = Board.fromRows(text.split('\n'));
        final fits =
            board.size == puzzle.size &&
            puzzle.givens.entries.every((e) => board[e.key] == e.value);
        if (!fits) throw const FormatException('Save does not match level');
        return board;
      }

      final game = GameState(
        level: saved.level,
        isChallenge: levelInfo(saved.level).isChallenge,
        generated: generated,
        board: parse(saved.board),
        history: [for (final b in saved.history) parse(b)],
        hintsUsed: saved.hintsUsed,
        undosUsed: saved.undosUsed,
        moves: saved.moves,
        elapsedBefore: saved.elapsed,
      );
      return game.isWon ? null : game;
    } on Object {
      return null;
    }
  }
}
