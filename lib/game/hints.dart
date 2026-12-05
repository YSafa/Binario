import '../core/generator.dart';
import '../core/logic_solver.dart';
import '../core/model.dart';
import '../core/rules.dart';

/// What a hint is about, in the order hints are looked for.
enum HintKind {
  /// The board breaks a rule; the hint points at the offending cells.
  ruleBroken,

  /// No rule is broken yet, but a placed symbol disagrees with the solution.
  wrongCell,

  /// A cell that is forced by logic, with the solver's reasoning.
  deduction,

  /// Fallback when the solver finds nothing: simply reveal a cell.
  reveal,
}

/// One hint: what to look at and, if possible, what to do.
class Hint {
  const Hint({
    required this.kind,
    this.target,
    this.symbol,
    this.highlight = const {},
    this.violation,
    this.deduction,
  });

  final HintKind kind;

  /// The cell the hint is about (`null` for [HintKind.ruleBroken]).
  final CellPosition? target;

  /// The symbol [target] should hold; `CellSymbol.empty` for a wrong cell
  /// that should be cleared; `null` for [HintKind.ruleBroken].
  final CellSymbol? symbol;

  /// Supporting cells to highlight (broken rule cells or deduction reasons).
  final Set<CellPosition> highlight;

  /// The broken rule, for [HintKind.ruleBroken].
  final Violation? violation;

  /// The solver step, for [HintKind.deduction].
  final Deduction? deduction;

  /// Whether the hint suggests a concrete move that can be applied.
  bool get canApply => target != null && symbol != null;
}

/// Finds the most useful hint for [board]: mistakes first (broken rules, then
/// wrong cells), then the easiest logical step. Returns `null` if the board
/// is already solved.
Hint? findHint(GeneratedPuzzle level, Board board) {
  final puzzle = level.puzzle;
  if (isSolved(puzzle, board)) return null;

  final violations = findViolations(puzzle, board);
  if (violations.isNotEmpty) {
    final v = violations.first;
    return Hint(
      kind: HintKind.ruleBroken,
      highlight: v.cells.toSet(),
      violation: v,
    );
  }

  for (final pos in board.positions) {
    final placed = board[pos];
    if (placed != CellSymbol.empty &&
        !puzzle.isLocked(pos) &&
        placed != level.solution[pos]) {
      return Hint(
        kind: HintKind.wrongCell,
        target: pos,
        symbol: CellSymbol.empty,
      );
    }
  }

  final step = nextDeduction(puzzle, board);
  if (step != null) {
    return Hint(
      kind: HintKind.deduction,
      target: step.position,
      symbol: step.symbol,
      highlight: step.reasons.toSet(),
      deduction: step,
    );
  }

  final empty = board.positions.firstWhere((p) => board[p] == CellSymbol.empty);
  return Hint(
    kind: HintKind.reveal,
    target: empty,
    symbol: level.solution[empty],
  );
}
