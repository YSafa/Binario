import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/generator.dart';
import '../core/levels.dart';
import '../core/model.dart';
import 'game_state.dart';

/// Builds the puzzle for a level number. A provider so tests can swap in
/// hand-made puzzles.
final levelGeneratorProvider =
    Provider<GeneratedPuzzle Function(int level)>((ref) => generateLevel);

/// The level currently being played, or `null` before one is started.
final gameControllerProvider =
    NotifierProvider<GameController, GameState?>(GameController.new);

/// Owns the [GameState] of the level in progress and applies player actions.
class GameController extends Notifier<GameState?> {
  @override
  GameState? build() => null;

  /// Starts level [level] from its initial board.
  void startLevel(int level) {
    final generated = ref.read(levelGeneratorProvider)(level);
    state = GameState(
      level: level,
      isHard: levelInfo(level).isHard,
      generated: generated,
      board: generated.puzzle.initialBoard(),
    );
  }

  /// Cycles the cell at [pos] (empty -> sun -> moon -> empty).
  /// Locked cells and finished levels are ignored.
  void tapCell(CellPosition pos) {
    final game = state;
    if (game == null || game.isWon || game.puzzle.isLocked(pos)) return;
    final next = nextSymbolOnTap(game.board[pos]);
    state = game.copyWith(board: game.puzzle.place(game.board, pos, next));
  }
}
