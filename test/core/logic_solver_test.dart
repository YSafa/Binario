import 'package:binario/core/logic_solver.dart';
import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:flutter_test/flutter_test.dart';

/// A complete, valid 6x6 solution (same as in rules_test.dart).
const _solution = ['SSMSMM', 'MMSMSS', 'MSMSSM', 'SMSMMS', 'SMMSSM', 'MSSMMS'];

CellPosition _p(int r, int c) => CellPosition(r, c);

/// A 6x6 board whose first row is [firstRow] and the rest empty.
Board _row(String firstRow) =>
    Board.fromRows([firstRow, for (var i = 0; i < 5; i++) '......']);

void main() {
  final plain = Puzzle();

  group('single techniques', () {
    test('pair: the end of a pair gets the opposite symbol', () {
      final step = nextDeduction(plain, _row('.SS...'))!;
      expect(step.technique, Technique.pair);
      expect(step.position, _p(0, 0));
      expect(step.symbol, CellSymbol.moon);
      expect(step.reasons, [_p(0, 1), _p(0, 2)]);
    });

    test('sandwich: the gap between two equal symbols is opposite', () {
      final step = nextDeduction(plain, _row('S.S...'))!;
      expect(step.technique, Technique.sandwich);
      expect(step.position, _p(0, 1));
      expect(step.symbol, CellSymbol.moon);
      expect(step.reasons, [_p(0, 0), _p(0, 2)]);
    });

    test('constraint: = copies and × flips the known symbol', () {
      final same = Constraint(_p(0, 0), _p(1, 0), ConstraintType.same);
      final diff = Constraint(_p(0, 5), _p(1, 5), ConstraintType.different);

      var step = nextDeduction(Puzzle(constraints: [same]), _row('S.....'))!;
      expect(step.technique, Technique.constraint);
      expect(step.position, _p(1, 0));
      expect(step.symbol, CellSymbol.star);
      expect(step.reasons, [_p(0, 0)]);
      expect(step.constraint, same);

      step = nextDeduction(Puzzle(constraints: [diff]), _row('.....M'))!;
      expect(step.position, _p(1, 5));
      expect(step.symbol, CellSymbol.star);
      expect(step.constraint, diff);
    });

    test('lineFull: a line with three stars gets moons elsewhere', () {
      final step = nextDeduction(plain, _row('SMSSM.'))!;
      expect(step.technique, Technique.lineFull);
      expect(step.position, _p(0, 5));
      expect(step.symbol, CellSymbol.moon);
      expect(step.reasons, [_p(0, 0), _p(0, 2), _p(0, 3)]);
      expect(step.line, boardLines(6).first);
    });

    test('lineAnalysis: two × pairs force the middle cells to differ', () {
      final puzzle = Puzzle(
        givens: {_p(0, 2): CellSymbol.star},
        constraints: [
          Constraint(_p(0, 0), _p(0, 1), ConstraintType.different),
          Constraint(_p(0, 4), _p(0, 5), ConstraintType.different),
        ],
      );
      final step = nextDeduction(puzzle, puzzle.initialBoard())!;
      expect(step.technique, Technique.lineAnalysis);
      expect(step.position, _p(0, 3));
      expect(step.symbol, CellSymbol.moon);
      expect(step.reasons, [_p(0, 2)]);
    });
  });

  group('priority', () {
    test('an easy technique wins over a harder one', () {
      final puzzle = Puzzle(
        givens: {
          _p(0, 2): CellSymbol.star,
          _p(3, 0): CellSymbol.moon,
          _p(3, 1): CellSymbol.moon,
        },
        constraints: [
          Constraint(_p(0, 0), _p(0, 1), ConstraintType.different),
          Constraint(_p(0, 4), _p(0, 5), ConstraintType.different),
        ],
      );
      final step = nextDeduction(puzzle, puzzle.initialBoard())!;
      expect(step.technique, Technique.pair);
      expect(step.position, _p(3, 2));
      expect(step.symbol, CellSymbol.star);
    });
  });

  group('nextDeduction edge cases', () {
    test('returns null on a board that breaks a rule', () {
      expect(nextDeduction(plain, _row('SSS...')), isNull);
    });

    test('returns null on a full board', () {
      expect(nextDeduction(plain, Board.fromRows(_solution)), isNull);
    });

    test('returns null on an empty board (nothing is forced)', () {
      expect(nextDeduction(plain, Board.empty()), isNull);
    });
  });

  group('solve', () {
    final solution = Board.fromRows(_solution);

    test('solves a checkerboard of givens back to the solution', () {
      final puzzle = Puzzle(
        givens: {
          for (final p in solution.positions)
            if ((p.row + p.col).isEven) p: solution[p],
        },
      );
      final result = solve(puzzle);
      expect(result.status, SolveStatus.solved);
      expect(result.board, solution);
      expect(result.steps, hasLength(18));
      expect(isSolved(puzzle, result.board), isTrue);
      expect(result.hardestTechnique, isNotNull);
      // Every deduction must be forced, so each one matches the solution.
      for (final step in result.steps) {
        expect(step.symbol, solution[step.position], reason: '$step');
      }
    });

    test('gets stuck on a puzzle that needs guessing', () {
      final result = solve(plain);
      expect(result.status, SolveStatus.stuck);
      expect(result.steps, isEmpty);
      expect(result.hardestTechnique, isNull);
    });

    test('reports an invalid starting board', () {
      final puzzle = Puzzle(
        givens: {
          _p(0, 0): CellSymbol.star,
          _p(0, 1): CellSymbol.star,
          _p(0, 2): CellSymbol.star,
        },
      );
      expect(solve(puzzle).status, SolveStatus.invalid);
    });

    test('reports a contradiction that no single rule shows yet', () {
      // Row 0: `S.S` is fine so far, but marks force (0,1) to be both a star
      // (= with (0,0)) and a moon (sandwich) -> invalid after the steps.
      final puzzle = Puzzle(
        givens: {_p(0, 0): CellSymbol.star, _p(0, 2): CellSymbol.star},
        constraints: [Constraint(_p(0, 0), _p(0, 1), ConstraintType.same)],
      );
      expect(solve(puzzle).status, SolveStatus.invalid);
    });
  });
}
