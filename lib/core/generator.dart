/// Seeded puzzle generator: the same seed and config always give the same
/// puzzle, and every puzzle can be solved by logic alone (no guessing).
///
/// Because acceptance is decided by the logic solver, changing the solver or
/// the generator changes which puzzle a seed produces.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'difficulty.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'seeded_random.dart';

/// Knobs for [generatePuzzle].
class GeneratorConfig {
  const GeneratorConfig({
    this.size = defaultBoardSize,
    this.maxTechnique = Technique.lineAnalysis,
    this.minTechnique = Technique.pair,
    this.constraintCount = 6,
    this.maxAttempts = 20,
    this.candidates = 1,
    this.minGivens = 0,
    this.pruneConstraints = true,
  });

  /// Board edge length.
  final int size;

  /// The hardest technique the puzzle may require.
  final Technique maxTechnique;

  /// The puzzle must require at least this technique (e.g. lineAnalysis for a
  /// hard level). Met on a best-effort basis within [maxAttempts].
  final Technique minTechnique;

  /// How many `=` / `×` marks are placed before redundant ones are removed.
  final int constraintCount;

  /// How many reproducible retries are made to meet [minTechnique].
  final int maxAttempts;

  /// How many puzzles meeting [minTechnique] to collect before returning
  /// the one with the highest difficulty score. 1 returns the first one;
  /// larger values make harder puzzles (used for hard levels).
  final int candidates;

  /// Stop removing given cells once this many are left, so early levels
  /// start with a fuller, gentler board. 0 removes as many as possible.
  final int minGivens;

  /// Remove `=` / `×` marks the solver does not need. Early levels keep
  /// them all, as extra help.
  final bool pruneConstraints;
}

/// A generated level: the puzzle, its unique solution and its difficulty.
class GeneratedPuzzle {
  const GeneratedPuzzle({
    required this.seed,
    required this.puzzle,
    required this.solution,
    required this.difficulty,
  });

  /// The seed it was generated from.
  final int seed;

  final Puzzle puzzle;

  /// The only solution; used to spot wrong cells for hints.
  final Board solution;

  final DifficultyScore difficulty;
}

/// Generates a logic-solvable puzzle from [seed].
///
/// Each attempt: build a random full solution, add random marks that agree
/// with it, then remove givens and marks one at a time (in random order),
/// keeping a removal only if the solver still solves the puzzle without
/// guessing and without exceeding [GeneratorConfig.maxTechnique]. If the
/// result does not need [GeneratorConfig.minTechnique], retry with a derived
/// seed. Once [GeneratorConfig.candidates] attempts qualify, the one with the
/// highest score is returned; after [GeneratorConfig.maxAttempts] the best
/// result found so far is returned.
GeneratedPuzzle generatePuzzle(
  int seed, [
  GeneratorConfig config = const GeneratorConfig(),
]) {
  if (config.maxTechnique.index < config.minTechnique.index) {
    throw ArgumentError('maxTechnique is easier than minTechnique');
  }
  GeneratedPuzzle? best, bestQualified;
  var qualified = 0;
  for (var attempt = 0; attempt < config.maxAttempts; attempt++) {
    final attemptSeed = attempt == 0
        ? seed
        : SeededRandom.deriveSeed(seed, attempt);
    final candidate = _generateOnce(seed, SeededRandom(attemptSeed), config);
    final hardest = candidate.difficulty.hardest?.index ?? -1;
    if (hardest >= config.minTechnique.index) {
      if (bestQualified == null ||
          candidate.difficulty.score > bestQualified.difficulty.score) {
        bestQualified = candidate;
      }
      if (++qualified >= config.candidates) return bestQualified;
    } else if (best == null ||
        _isHarder(candidate.difficulty, best.difficulty)) {
      best = candidate;
    }
  }
  return bestQualified ?? best!;
}

bool _isHarder(DifficultyScore a, DifficultyScore b) {
  final ha = a.hardest?.index ?? -1, hb = b.hardest?.index ?? -1;
  return ha != hb ? ha > hb : a.score > b.score;
}

GeneratedPuzzle _generateOnce(
  int seed,
  SeededRandom random,
  GeneratorConfig config,
) {
  final size = config.size;
  final solution = generateSolution(random, size);

  final constraints = random
      .shuffle(_adjacentPairs(size))
      .take(config.constraintCount)
      .map(
        (pair) => Constraint(
          pair.$1,
          pair.$2,
          solution[pair.$1] == solution[pair.$2]
              ? ConstraintType.same
              : ConstraintType.different,
        ),
      )
      .toList();
  final givens = {for (final p in solution.positions) p: solution[p]};

  bool acceptable(Puzzle puzzle) {
    final result = solve(puzzle);
    return result.isSolved &&
        (result.hardestTechnique?.index ?? -1) <= config.maxTechnique.index;
  }

  for (final pos in random.shuffle(solution.positions.toList())) {
    if (givens.length <= config.minGivens) break;
    final symbol = givens.remove(pos)!;
    if (!acceptable(
      Puzzle(size: size, givens: givens, constraints: constraints),
    )) {
      givens[pos] = symbol;
    }
  }
  for (final mark
      in config.pruneConstraints
          ? random.shuffle(List.of(constraints))
          : const <Constraint>[]) {
    final index = constraints.indexOf(mark);
    constraints.removeAt(index);
    if (!acceptable(
      Puzzle(size: size, givens: givens, constraints: constraints),
    )) {
      constraints.insert(index, mark);
    }
  }

  final puzzle = Puzzle(size: size, givens: givens, constraints: constraints);
  return GeneratedPuzzle(
    seed: seed,
    puzzle: puzzle,
    solution: solution,
    difficulty: DifficultyScore.fromSolve(solve(puzzle)),
  );
}

/// Builds a random complete board that follows every line rule, by
/// backtracking over the cells in reading order with a random symbol order.
Board generateSolution(SeededRandom random, [int size = defaultBoardSize]) {
  final positions = Board.empty(size).positions.toList();
  Board? result;

  bool fill(Board board, int i) {
    if (i == positions.length) {
      result = board;
      return true;
    }
    final pos = positions[i];
    final first = random.nextBool() ? CellSymbol.star : CellSymbol.moon;
    for (final symbol in [first, first.opposite]) {
      final next = board.withSymbol(pos, symbol);
      if (_linesOk(next, pos) && fill(next, i + 1)) return true;
    }
    return false;
  }

  fill(Board.empty(size), 0);
  return result!;
}

/// Whether the row and column through [pos] break no line rule.
bool _linesOk(Board board, CellPosition pos) {
  final size = board.size;
  final row = [for (var c = 0; c < size; c++) CellPosition(pos.row, c)];
  final col = [for (var r = 0; r < size; r++) CellPosition(r, pos.col)];
  for (final line in [row, col]) {
    var stars = 0, moons = 0;
    for (var i = 0; i < size; i++) {
      final s = board[line[i]];
      if (s == CellSymbol.star) stars++;
      if (s == CellSymbol.moon) moons++;
      if (s != CellSymbol.empty &&
          i >= 2 &&
          board[line[i - 1]] == s &&
          board[line[i - 2]] == s) {
        return false;
      }
    }
    if (stars > size ~/ 2 || moons > size ~/ 2) return false;
  }
  return true;
}

/// Every pair of edge-adjacent cells, horizontal pairs first.
List<(CellPosition, CellPosition)> _adjacentPairs(int size) => [
  for (var r = 0; r < size; r++)
    for (var c = 0; c + 1 < size; c++)
      (CellPosition(r, c), CellPosition(r, c + 1)),
  for (var r = 0; r + 1 < size; r++)
    for (var c = 0; c < size; c++) (CellPosition(r, c), CellPosition(r + 1, c)),
];
