import '../core/generator.dart';
import '../core/model.dart';
import '../core/rules.dart';

/// Immutable snapshot of one level being played.
///
/// The [GameController] replaces it on every change; widgets rebuild from it.
class GameState {
  GameState({
    required this.level,
    required this.isHard,
    required this.generated,
    required this.board,
  });

  /// 1-based level number.
  final int level;

  /// Whether this level is flagged as a hard level.
  final bool isHard;

  /// The generated level: puzzle, solution and difficulty.
  final GeneratedPuzzle generated;

  /// The player's current board.
  final Board board;

  Puzzle get puzzle => generated.puzzle;

  /// Every rule the current board breaks (shown live on the board).
  late final List<Violation> violations = findViolations(puzzle, board);

  /// Every cell involved in at least one broken rule.
  late final Set<CellPosition> errorCells = {
    for (final v in violations) ...v.cells,
  };

  /// Whether the board is a complete, correct solution.
  late final bool isWon = isSolved(puzzle, board);

  GameState copyWith({Board? board}) => GameState(
        level: level,
        isHard: isHard,
        generated: generated,
        board: board ?? this.board,
      );
}

/// The symbol a tap moves a cell to: empty -> sun -> moon -> empty.
CellSymbol nextSymbolOnTap(CellSymbol current) => switch (current) {
      CellSymbol.empty => CellSymbol.sun,
      CellSymbol.sun => CellSymbol.moon,
      CellSymbol.moon => CellSymbol.empty,
    };
