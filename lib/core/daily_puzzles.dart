/// Daily puzzles: generating the puzzle of a [DailyDay] and its compact text
/// form, which is uploaded to the server ahead of time and downloaded by the
/// app when the day starts.
///
/// The seed of every day is derived from a secret that is never stored in the
/// repository, so nobody can compute a future day's puzzle from the source.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'daily.dart';
import 'difficulty.dart';
import 'generator.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'seeded_random.dart';

/// The first day daily seeds are counted from (any fixed day works).
final _epoch = DailyDay(2026, 1, 1);

/// Generator settings for each daily difficulty, borrowed from the level
/// curve so a daily feels like a familiar level.
GeneratorConfig dailyConfig(DailyDifficulty difficulty) => switch (difficulty) {
  // Pairs, sandwiches and marks only (like levels 4-6), with fewer givens.
  DailyDifficulty.easy => const GeneratorConfig(
    maxTechnique: Technique.constraint,
    minGivens: 12,
  ),
  // Like levels 16-50: no whole-line analysis, fewer givens.
  DailyDifficulty.medium => const GeneratorConfig(
    maxTechnique: Technique.lineFull,
    minGivens: 9,
  ),
  // Like a challenge level: whole-line analysis required, hardest of three.
  DailyDifficulty.hard => const GeneratorConfig(
    minTechnique: Technique.lineAnalysis,
    maxTechnique: Technique.lineAnalysis,
    constraintCount: 10,
    candidates: 3,
  ),
};

/// Generates the puzzle of [day] from [secret]. The same day and secret
/// always give the same puzzle and difficulty.
DailyPuzzle generateDaily(DailyDay day, int secret) {
  final seed = SeededRandom.deriveSeed(secret, _epoch.daysUntil(day));
  final difficulty = DailyDifficulty.pick(
    SeededRandom(SeededRandom.deriveSeed(seed, 0xDA11)),
  );
  final generated = generatePuzzle(seed, dailyConfig(difficulty));
  return DailyPuzzle(
    day: day,
    difficulty: difficulty,
    puzzle: generated.puzzle,
    solution: generated.solution,
    score: generated.difficulty,
  );
}

/// One day's puzzle with its only solution.
class DailyPuzzle {
  const DailyPuzzle({
    required this.day,
    required this.difficulty,
    required this.puzzle,
    required this.solution,
    this.score,
  });

  final DailyDay day;
  final DailyDifficulty difficulty;
  final Puzzle puzzle;

  /// The only solution. The server keeps it apart from the puzzle and
  /// compares the board a player sends against it.
  final Board solution;

  /// How hard the solver found it; only known right after generating.
  final DifficultyScore? score;

  /// The board as one line of cell codes in reading order (see
  /// [CellSymbol.code]), e.g. `S..M..` for a row; used for givens, solutions
  /// and the boards players send.
  static String boardCode(Board board) => board.toString().replaceAll('\n', '');

  /// Parses [boardCode] output for a square board.
  static Board boardFromCode(String code) {
    final size = _sqrt(code.length);
    return Board.fromRows([
      for (var r = 0; r < size; r++) code.substring(r * size, (r + 1) * size),
    ]);
  }

  /// A mark as `row,col,row,col,=` (`=` same, `x` different).
  static String constraintCode(Constraint c) =>
      '${c.first.row},${c.first.col},${c.second.row},${c.second.col},'
      '${c.type == ConstraintType.same ? '=' : 'x'}';

  /// Parses [constraintCode] output.
  static Constraint constraintFromCode(String code) {
    final parts = code.split(',');
    if (parts.length != 5 || (parts[4] != '=' && parts[4] != 'x')) {
      throw FormatException('Bad constraint', code);
    }
    final n = [for (var i = 0; i < 4; i++) int.parse(parts[i])];
    return Constraint(
      CellPosition(n[0], n[1]),
      CellPosition(n[2], n[3]),
      parts[4] == '=' ? ConstraintType.same : ConstraintType.different,
    );
  }

  /// What every player may download once the day starts (no solution).
  Map<String, Object?> toPublicJson() => {
    'day': day.key,
    'difficulty': difficulty.name,
    'givens': boardCode(puzzle.initialBoard()),
    'constraints': [for (final c in puzzle.constraints) constraintCode(c)],
  };

  /// The public part plus the solution, for the upload file.
  Map<String, Object?> toJson() => {
    ...toPublicJson(),
    'solution': boardCode(solution),
  };

  /// Reads [toJson] output. Without `solution` (the public form) an empty
  /// board stands in for it.
  factory DailyPuzzle.fromJson(Map<String, Object?> json) {
    final givensBoard = boardFromCode(json['givens']! as String);
    final solution = json['solution'] as String?;
    return DailyPuzzle(
      day: DailyDay.parse(json['day']! as String),
      difficulty: DailyDifficulty.values.byName(json['difficulty']! as String),
      puzzle: Puzzle(
        size: givensBoard.size,
        givens: {
          for (final p in givensBoard.positions)
            if (givensBoard[p] != CellSymbol.empty) p: givensBoard[p],
        },
        constraints: [
          for (final c in (json['constraints']! as List).cast<String>())
            constraintFromCode(c),
        ],
      ),
      solution: solution == null
          ? Board.empty(givensBoard.size)
          : boardFromCode(solution),
    );
  }

  static int _sqrt(int n) {
    for (var s = 2; s * s <= n; s += 2) {
      if (s * s == n) return s;
    }
    throw FormatException('Not a square even-sized board: $n cells');
  }
}
