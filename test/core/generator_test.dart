import 'package:binario/core/difficulty.dart';
import 'package:binario/core/generator.dart';
import 'package:binario/core/logic_solver.dart';
import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:binario/core/seeded_random.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('generateSolution', () {
    test('produces valid, full, reproducible boards', () {
      for (var seed = 0; seed < 50; seed++) {
        final board = generateSolution(SeededRandom(seed));
        expect(isSolved(Puzzle(), board), isTrue, reason: 'seed $seed');
        expect(generateSolution(SeededRandom(seed)), board);
      }
    });
  });

  group('generatePuzzle', () {
    final generated = [
      for (var seed = 0; seed < 50; seed++) generatePuzzle(seed),
    ];

    test('is deterministic per seed', () {
      for (final g in generated.take(5)) {
        final again = generatePuzzle(g.seed);
        expect(again.solution, g.solution);
        expect(again.puzzle.givens, g.puzzle.givens);
        expect(again.puzzle.constraints, g.puzzle.constraints);
      }
    });

    test('different seeds give different puzzles', () {
      final solutions = generated.map((g) => g.solution.toString()).toSet();
      expect(solutions.length, greaterThan(40));
    });

    test('every puzzle is solved by logic alone, to its solution', () {
      for (final g in generated) {
        final result = solve(g.puzzle);
        expect(result.status, SolveStatus.solved, reason: 'seed ${g.seed}');
        expect(result.board, g.solution, reason: 'seed ${g.seed}');
      }
    });

    test('givens and marks agree with the solution', () {
      for (final g in generated) {
        for (final MapEntry(:key, :value) in g.puzzle.givens.entries) {
          expect(g.solution[key], value);
        }
        for (final c in g.puzzle.constraints) {
          expect(c.isSatisfiedBy(g.solution), isTrue);
        }
      }
    });

    test('removes clues: every puzzle has empty cells', () {
      for (final g in generated) {
        expect(g.puzzle.givens.length, lessThan(36));
        expect(g.difficulty.steps, 36 - g.puzzle.givens.length);
      }
    });

    test('respects maxTechnique', () {
      const easy = GeneratorConfig(maxTechnique: Technique.constraint);
      for (var seed = 0; seed < 20; seed++) {
        final g = generatePuzzle(seed, easy);
        expect(
          g.difficulty.hardest!.index,
          lessThanOrEqualTo(Technique.constraint.index),
        );
      }
    });

    test('meets minTechnique', () {
      const hard = GeneratorConfig(minTechnique: Technique.lineAnalysis);
      for (var seed = 0; seed < 20; seed++) {
        expect(
          generatePuzzle(seed, hard).difficulty.needsLineAnalysis,
          isTrue,
          reason: 'seed $seed',
        );
      }
    });

    test('more candidates never give an easier puzzle', () {
      const one = GeneratorConfig(minTechnique: Technique.lineAnalysis);
      const four = GeneratorConfig(
        minTechnique: Technique.lineAnalysis,
        candidates: 4,
      );
      for (var seed = 0; seed < 10; seed++) {
        final a = generatePuzzle(seed, one), b = generatePuzzle(seed, four);
        expect(b.difficulty.score, greaterThanOrEqualTo(a.difficulty.score));
        expect(b.difficulty.needsLineAnalysis, isTrue);
        expect(solve(b.puzzle).board, b.solution);
      }
    });

    test('minGivens and pruneConstraints: false keep a fuller board', () {
      const gentle = GeneratorConfig(
        minGivens: 16,
        constraintCount: 5,
        pruneConstraints: false,
      );
      for (var seed = 0; seed < 10; seed++) {
        final g = generatePuzzle(seed, gentle);
        expect(g.puzzle.givens.length, greaterThanOrEqualTo(16));
        expect(g.puzzle.constraints, hasLength(5));
        expect(solve(g.puzzle).board, g.solution);
      }
    });

    test('rejects a config whose max is easier than its min', () {
      expect(
        () => generatePuzzle(
          0,
          const GeneratorConfig(
            minTechnique: Technique.lineAnalysis,
            maxTechnique: Technique.pair,
          ),
        ),
        throwsArgumentError,
      );
    });
  });

  group('DifficultyScore', () {
    test('weights each step by its technique', () {
      // Row 0 `SMSSM.` -> lineFull for (0,5); nothing else is forced.
      final puzzle = Puzzle(
        givens: {
          CellPosition(0, 0): CellSymbol.star,
          CellPosition(0, 1): CellSymbol.moon,
          CellPosition(0, 2): CellSymbol.star,
          CellPosition(0, 3): CellSymbol.star,
          CellPosition(0, 4): CellSymbol.moon,
        },
      );
      final result = solve(puzzle);
      final score = DifficultyScore.fromSolve(result);
      expect(score.steps, result.steps.length);
      expect(score.hardest, result.hardestTechnique);
      expect(
        score.score,
        result.steps
            .map((s) => techniqueWeights[s.technique]!)
            .fold(0, (a, b) => a + b),
      );
      expect(
        score.techniqueCounts.values.fold(0, (a, b) => a + b),
        score.steps,
      );
    });

    test('an already full puzzle scores zero', () {
      final g = generatePuzzle(1);
      final full = Puzzle(
        givens: {for (final p in g.solution.positions) p: g.solution[p]},
      );
      final score = DifficultyScore.fromSolve(solve(full));
      expect(score.score, 0);
      expect(score.hardest, isNull);
    });
  });
}
