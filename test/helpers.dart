import 'package:binario/core/difficulty.dart';
import 'package:binario/core/generator.dart';
import 'package:binario/core/logic_solver.dart';
import 'package:binario/core/model.dart';

/// A complete, valid 6x6 solution shared by tests.
const testSolutionRows = [
  'SSMSMM',
  'MMSMSS',
  'MSMSSM',
  'SMSMMS',
  'SMMSSM',
  'MSSMMS',
];

final testSolution = Board.fromRows(testSolutionRows);

/// A hand-made level built from [testSolution]: every cell is given except
/// those in [empty], plus the optional [constraints].
GeneratedPuzzle testLevel({
  required Set<CellPosition> empty,
  List<Constraint> constraints = const [],
}) {
  final puzzle = Puzzle(
    givens: {
      for (final p in testSolution.positions)
        if (!empty.contains(p)) p: testSolution[p],
    },
    constraints: constraints,
  );
  return GeneratedPuzzle(
    seed: 0,
    puzzle: puzzle,
    solution: testSolution,
    difficulty: DifficultyScore.fromSolve(solve(puzzle)),
  );
}
