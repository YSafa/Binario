/// Difficulty scoring: how hard a puzzle is for a human, based on the steps
/// the logic solver needed.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'logic_solver.dart';

/// How much one step of each technique adds to [DifficultyScore.score].
const Map<Technique, int> techniqueWeights = {
  Technique.pair: 1,
  Technique.sandwich: 1,
  Technique.constraint: 1,
  Technique.lineFull: 2,
  Technique.lineAnalysis: 5,
};

/// A puzzle's difficulty, derived from a [SolveResult].
class DifficultyScore {
  /// Scores the steps of [result]. The result should be
  /// [SolveStatus.solved]; otherwise the score only covers the steps taken.
  factory DifficultyScore.fromSolve(SolveResult result) {
    final counts = {for (final t in Technique.values) t: 0};
    var score = 0;
    for (final step in result.steps) {
      counts[step.technique] = counts[step.technique]! + 1;
      score += techniqueWeights[step.technique]!;
    }
    return DifficultyScore._(
      hardest: result.hardestTechnique,
      steps: result.steps.length,
      techniqueCounts: Map.unmodifiable(counts),
      score: score,
    );
  }

  const DifficultyScore._({
    required this.hardest,
    required this.steps,
    required this.techniqueCounts,
    required this.score,
  });

  /// The hardest technique needed, or `null` if no step was needed.
  final Technique? hardest;

  /// Number of deduction steps (= empty cells at the start).
  final int steps;

  /// How many steps used each technique (every technique is a key).
  final Map<Technique, int> techniqueCounts;

  /// Weighted sum of all steps (see [techniqueWeights]); higher is harder.
  final int score;

  /// Whether the puzzle needs [Technique.lineAnalysis] at least once.
  bool get needsLineAnalysis => hardest == Technique.lineAnalysis;

  @override
  String toString() =>
      'DifficultyScore(score: $score, steps: $steps, hardest: ${hardest?.name})';
}
