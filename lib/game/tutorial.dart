import '../core/model.dart';
import 'economy.dart';

/// What a tutorial step teaches. The UI turns each kind into text.
enum TutorialStepKind {
  /// How tapping cycles a cell: empty -> star -> moon -> empty.
  tap,

  /// No three equal symbols side by side.
  pair,

  /// Three stars and three moons per line.
  lineFull,

  /// `=` and `×` marks.
  constraint,

  /// What the helpers give each level; the end of the tutorial.
  finish,
}

/// One step: the player must put [symbol] into [target]; [highlight] marks
/// the cells the explanation points at.
///
/// A step can also teach a [helper]: it must be pressed before the target
/// can be filled. [wrong] symbols are put on the board when the step
/// starts, as mistakes for undo or "Hatasız" to take back.
class TutorialStep {
  const TutorialStep({
    required this.kind,
    this.target,
    this.symbol,
    this.highlight = const {},
    this.helper,
    this.wrong = const {},
  });

  final TutorialStepKind kind;

  /// The cell to fill, or `null` for the closing step.
  final CellPosition? target;
  final CellSymbol? symbol;
  final Set<CellPosition> highlight;

  /// The helper this step teaches, if any.
  final Helper? helper;

  /// Mistakes placed when the step starts.
  final Map<CellPosition, CellSymbol> wrong;
}

/// The hand-made tutorial level: a complete solution with one empty cell
/// per lesson, so each step focuses on a single rule.
class Tutorial {
  Tutorial._(this.solution, this.puzzle, this.steps);

  /// Builds the tutorial.
  factory Tutorial() {
    final solution = Board.fromRows(const [
      'SSMSMM',
      'MMSMSS',
      'MSMSSM',
      'SMSMMS',
      'SMMSSM',
      'MSSMMS',
    ]);
    CellPosition p(int r, int c) => CellPosition(r, c);
    final steps = [
      TutorialStep(
        kind: TutorialStepKind.tap,
        target: p(3, 0),
        symbol: CellSymbol.star,
      ),
      TutorialStep(
        kind: TutorialStepKind.pair,
        target: p(4, 3),
        symbol: CellSymbol.star,
        highlight: {p(4, 1), p(4, 2)},
        helper: Helper.hint,
      ),
      TutorialStep(
        kind: TutorialStepKind.lineFull,
        target: p(1, 5),
        symbol: CellSymbol.star,
        highlight: {p(1, 0), p(1, 1), p(1, 3)},
        helper: Helper.undo,
        wrong: {p(1, 5): CellSymbol.moon},
      ),
      TutorialStep(
        kind: TutorialStepKind.constraint,
        target: p(5, 4),
        symbol: CellSymbol.moon,
        highlight: {p(5, 3)},
        helper: Helper.rewind,
        wrong: {p(5, 4): CellSymbol.star, p(5, 5): CellSymbol.moon},
      ),
      const TutorialStep(kind: TutorialStepKind.finish),
    ];
    // The mark used by the constraint lesson.
    final puzzle = Puzzle(
      constraints: [Constraint(p(5, 3), p(5, 4), ConstraintType.same)],
    );
    return Tutorial._(solution, puzzle, steps);
  }

  /// The finished board.
  final Board solution;

  /// No given (locked) cells, so every symbol is drawn like a player's; it
  /// only carries the `=` mark of the constraint lesson.
  final Puzzle puzzle;

  final List<TutorialStep> steps;

  /// The board shown at the start: the solution with every lesson's target
  /// cell, and every cell a lesson puts a mistake on, emptied.
  Board startBoard() {
    var board = solution;
    for (final step in steps) {
      for (final p in [?step.target, ...step.wrong.keys]) {
        board = board.withSymbol(p, CellSymbol.empty);
      }
    }
    return board;
  }
}
