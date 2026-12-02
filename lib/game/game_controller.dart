import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/generator.dart';
import '../core/levels.dart';
import '../core/model.dart';
import 'game_state.dart';
import 'hints.dart';
import 'progress.dart';

/// Builds the puzzle for a level number. A provider so tests can swap in
/// hand-made puzzles.
final levelGeneratorProvider =
    Provider<GeneratedPuzzle Function(int level)>((ref) => generateLevel);

/// The current time. A provider so tests can control the clock.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// The level currently being played, or `null` before one is started.
final gameControllerProvider =
    NotifierProvider<GameController, GameState?>(GameController.new);

/// Owns the [GameState] of the level in progress and applies player actions:
/// moves, undo, hints and the play clock.
class GameController extends Notifier<GameState?> {
  @override
  GameState? build() => null;

  DateTime _now() => ref.read(clockProvider)();

  /// Starts level [level] from its initial board, with the clock running.
  void startLevel(int level) {
    final generated = ref.read(levelGeneratorProvider)(level);
    state = GameState(
      level: level,
      isHard: levelInfo(level).isHard,
      generated: generated,
      board: generated.puzzle.initialBoard(),
      runningSince: _now(),
    );
  }

  /// Cycles the cell at [pos] (empty -> sun -> moon -> empty).
  /// Locked cells and finished levels are ignored.
  void tapCell(CellPosition pos) {
    final game = state;
    if (game == null || game.isWon || game.puzzle.isLocked(pos)) return;
    final next = nextSymbolOnTap(game.board[pos]);
    _move(game, game.puzzle.place(game.board, pos, next));
  }

  /// Restores the board before the last move.
  void undo() {
    final game = state;
    if (game == null || !game.canUndo) return;
    state = game.copyWith(
      board: game.history.last,
      history: game.history.sublist(0, game.history.length - 1),
      clearHint: true,
    );
  }

  /// Looks for a hint (mistakes first, then the next logical step) and shows
  /// it. Does nothing once the level is won.
  void showHint() {
    final game = state;
    if (game == null || game.isWon) return;
    final hint = findHint(game.generated, game.board);
    if (hint == null) return;
    state = game.copyWith(hint: hint, hintsUsed: game.hintsUsed + 1);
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
    state = game!.copyWith(clearHint: true);
  }

  /// Stops the clock (app in background, screen left).
  void pause() {
    final game = state;
    if (game == null || game.runningSince == null) return;
    state = game.copyWith(
      elapsedBefore: game.elapsedAt(_now()),
      runningSince: null,
    );
  }

  /// Restarts the clock unless the level is already won.
  void resume() {
    final game = state;
    if (game == null || game.isWon || game.runningSince != null) return;
    state = game.copyWith(runningSince: _now());
  }

  /// Applies a new board as one undoable move; stops the clock and records
  /// progress when it solves the level.
  void _move(GameState game, Board board) {
    var next = game.copyWith(
      board: board,
      history: [...game.history, game.board],
      clearHint: true,
    );
    if (next.isWon) {
      next = next.copyWith(
        elapsedBefore: next.elapsedAt(_now()),
        runningSince: null,
      );
      ref.read(progressProvider.notifier).levelCompleted(game.level);
    }
    state = next;
  }
}
