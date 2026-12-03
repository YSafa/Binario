import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/generator.dart';
import '../core/levels.dart';
import '../core/model.dart';
import '../storage/game_storage.dart';
import 'game_state.dart';
import 'hints.dart';
import 'level_records.dart';
import 'progress.dart';

/// Builds the puzzle for a level number. A provider so tests can swap in
/// hand-made puzzles.
final levelGeneratorProvider = Provider<GeneratedPuzzle Function(int level)>(
  (ref) => generateLevel,
);

/// The current time. A provider so tests can control the clock.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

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

  DateTime _now() => ref.read(clockProvider)();

  /// Starts level [level] from its initial board, with the clock running.
  void startLevel(int level) {
    final generated = ref.read(levelGeneratorProvider)(level);
    _set(
      GameState(
        level: level,
        isChallenge: levelInfo(level).isChallenge,
        generated: generated,
        board: generated.puzzle.initialBoard(),
        runningSince: _now(),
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
      _set(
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

  /// Restores the board before the last move.
  void undo() {
    final game = state;
    if (game == null || !game.canUndo) return;
    _set(
      game.copyWith(
        board: game.history.last,
        history: game.history.sublist(0, game.history.length - 1),
        moves: game.moves > 0 ? game.moves - 1 : 0,
        clearHint: true,
      ),
    );
  }

  /// Goes back to the most recent board in the undo history whose filled
  /// cells are all correct ("Hatasız"), as if undo were pressed that many
  /// times: the later boards are dropped and the move counter goes down by
  /// the same number of steps. Does nothing while the board has no wrong
  /// cell.
  void rewindToLastCorrect() {
    final game = state;
    if (game == null || !game.hasWrongCells) return;
    final index = game.history.lastIndexWhere(game.isCorrectSoFar);
    if (index < 0) return;
    final steps = game.history.length - index;
    _set(
      game.copyWith(
        board: game.history[index],
        history: game.history.sublist(0, index),
        moves: game.moves > steps ? game.moves - steps : 0,
        clearHint: true,
      ),
    );
  }

  /// Puts the level back to its initial board and the move counter to zero.
  /// The board can still be brought back with undo; the clock keeps running.
  void restart() {
    final game = state;
    if (game == null || game.isWon) return;
    final initial = game.puzzle.initialBoard();
    if (game.board == initial) return;
    _set(game.copyWith(
      board: initial,
      history: [...game.history, game.board],
      moves: 0,
      clearHint: true,
    ));
  }

  /// Looks for a hint (mistakes first, then the next logical step) and shows
  /// it. Does nothing once the level is won.
  void showHint() {
    final game = state;
    if (game == null || game.isWon) return;
    final hint = findHint(game.generated, game.board);
    if (hint == null) return;
    _set(game.copyWith(hint: hint, hintsUsed: game.hintsUsed + 1));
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
    _set(game!.copyWith(clearHint: true));
  }

  /// Stops the clock (app in background, screen left).
  void pause() {
    final game = state;
    if (game == null || game.runningSince == null) return;
    _set(
      game.copyWith(elapsedBefore: game.elapsedAt(_now()), runningSince: null),
    );
  }

  /// Restarts the clock unless the level is already won.
  void resume() {
    final game = state;
    if (game == null || game.isWon || game.runningSince != null) return;
    _set(game.copyWith(runningSince: _now()));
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
    if (next.isWon) {
      // Records are per level: only beating an earlier solve of this same
      // level counts (a first solve has nothing to beat).
      final before = ref.read(levelRecordsProvider)[game.level];
      final time = next.elapsedAt(_now());
      next = next.copyWith(
        elapsedBefore: time,
        runningSince: null,
        lastMove: tappedCell,
        newMoveRecord: before != null && next.moves < before.fewestMoves,
        newTimeRecord:
            before != null && time.inSeconds < before.bestTime.inSeconds,
      );
      ref
          .read(levelRecordsProvider.notifier)
          .recordSolve(
            game.level,
            time: time,
            moves: next.moves,
            hints: next.hintsUsed,
          );
      ref
          .read(progressProvider.notifier)
          .levelCompleted(
            game.level,
            time: time,
            hints: next.hintsUsed,
            moves: next.moves,
          );
    }
    _set(next);
  }

  /// Publishes [game] and saves it (or clears the save once it is won).
  void _set(GameState game) {
    state = game;
    final storage = ref.read(storageProvider);
    if (game.isWon) {
      storage.clearGame();
    } else {
      storage.saveGame(
        SavedGame(
          level: game.level,
          board: game.board.toString(),
          history: [for (final b in game.history) b.toString()],
          elapsed: game.elapsedAt(_now()),
          hintsUsed: game.hintsUsed,
          moves: game.moves,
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
        moves: saved.moves,
        elapsedBefore: saved.elapsed,
      );
      return game.isWon ? null : game;
    } on Object {
      return null;
    }
  }
}
