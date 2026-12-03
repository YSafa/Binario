import '../core/model.dart';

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

  /// Hint and undo; the end of the tutorial.
  finish,
}

/// One step: the player must put [symbol] into [target]; [highlight] marks
/// the cells the explanation points at.
class TutorialStep {
  const TutorialStep({
    required this.kind,
    this.target,
    this.symbol,
    this.highlight = const {},
  });

  final TutorialStepKind kind;

  /// The cell to fill, or `null` for the closing step.
  final CellPosition? target;
  final CellSymbol? symbol;
  final Set<CellPosition> highlight;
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
      ),
      TutorialStep(
        kind: TutorialStepKind.lineFull,
        target: p(1, 5),
        symbol: CellSymbol.star,
        highlight: {p(1, 0), p(1, 1), p(1, 3)},
      ),
      TutorialStep(
        kind: TutorialStepKind.constraint,
        target: p(5, 4),
        symbol: CellSymbol.moon,
        highlight: {p(5, 3)},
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
  /// cell emptied.
  Board startBoard() {
    var board = solution;
    for (final step in steps) {
      if (step.target != null) {
        board = board.withSymbol(step.target!, CellSymbol.empty);
      }
    }
    return board;
  }
}
