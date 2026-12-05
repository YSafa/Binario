import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:flutter_test/flutter_test.dart';

/// A complete, valid 6x6 solution used by several tests.
const _solution = ['SSMSMM', 'MMSMSS', 'MSMSSM', 'SMSMMS', 'SMMSSM', 'MSSMMS'];

CellPosition _p(int r, int c) => CellPosition(r, c);

void main() {
  final plain = Puzzle();

  group('boardLines', () {
    test('returns every row then every column', () {
      final lines = boardLines(6);
      expect(lines, hasLength(12));
      expect(lines.first, [for (var c = 0; c < 6; c++) _p(0, c)]);
      expect(lines[6], [for (var r = 0; r < 6; r++) _p(r, 0)]);
    });
  });

  group('three in a row', () {
    test('flags three equal symbols in a row', () {
      final board = Board.fromRows([
        '.SSS..',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);
      expect(findViolations(plain, board), [
        Violation(ViolationType.threeInARow, [_p(0, 1), _p(0, 2), _p(0, 3)]),
      ]);
    });

    test('flags three equal symbols in a column', () {
      final board = Board.fromRows([
        '......',
        '......',
        '.....M',
        '.....M',
        '.....M',
        '......',
      ]);
      expect(findViolations(plain, board), [
        Violation(ViolationType.threeInARow, [_p(2, 5), _p(3, 5), _p(4, 5)]),
      ]);
    });

    test('reports a longer run once, covering all of it', () {
      final board = Board.fromRows([
        'SSSS..',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);
      final runs = findViolations(
        plain,
        board,
      ).where((v) => v.type == ViolationType.threeInARow);
      expect(runs, [
        Violation(ViolationType.threeInARow, [
          _p(0, 0),
          _p(0, 1),
          _p(0, 2),
          _p(0, 3),
        ]),
      ]);
    });

    test('pairs and gaps are allowed', () {
      final board = Board.fromRows([
        'SS.M.S',
        'MM.S.M',
        '......',
        '......',
        '......',
        '......',
      ]);
      expect(findViolations(plain, board), isEmpty);
    });
  });

  group('too many in a line', () {
    test('flags four stars in a row even without a run of three', () {
      final tooMany = Board.fromRows([
        'SSMSS.',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);
      expect(findViolations(plain, tooMany), [
        Violation(ViolationType.tooManyInLine, [
          _p(0, 0),
          _p(0, 1),
          _p(0, 3),
          _p(0, 4),
        ]),
      ]);
    });

    test('flags four moons in a column', () {
      final board = Board.fromRows([
        'M.....',
        'M.....',
        'S.....',
        'M.....',
        'M.....',
        '......',
      ]);
      expect(findViolations(plain, board), [
        Violation(ViolationType.tooManyInLine, [
          _p(0, 0),
          _p(1, 0),
          _p(3, 0),
          _p(4, 0),
        ]),
      ]);
    });

    test('three of a symbol is allowed', () {
      final board = Board.fromRows([
        'S.S.S.',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);
      expect(findViolations(plain, board), isEmpty);
    });
  });

  group('constraints', () {
    final same = Constraint(_p(0, 0), _p(0, 1), ConstraintType.same);
    final diff = Constraint(_p(1, 0), _p(2, 0), ConstraintType.different);
    final puzzle = Puzzle(constraints: [same, diff]);

    test('broken = and × marks are reported with their cells', () {
      final board = Board.empty()
          .withSymbol(_p(0, 0), CellSymbol.star)
          .withSymbol(_p(0, 1), CellSymbol.moon)
          .withSymbol(_p(1, 0), CellSymbol.moon)
          .withSymbol(_p(2, 0), CellSymbol.moon);
      expect(findViolations(puzzle, board), [
        Violation(ViolationType.constraintBroken, [_p(0, 0), _p(0, 1)]),
        Violation(ViolationType.constraintBroken, [_p(1, 0), _p(2, 0)]),
      ]);
    });

    test('half-filled constraints are not broken', () {
      final board = Board.empty()
          .withSymbol(_p(0, 0), CellSymbol.star)
          .withSymbol(_p(2, 0), CellSymbol.moon);
      expect(findViolations(puzzle, board), isEmpty);
    });
  });

  group('isValid / isSolved', () {
    final solution = Board.fromRows(_solution);

    test('a full correct board is solved', () {
      expect(isValid(plain, solution), isTrue);
      expect(isSolved(plain, solution), isTrue);
    });

    test('a valid but incomplete board is not solved', () {
      final partial = solution.withSymbol(_p(3, 3), CellSymbol.empty);
      expect(isValid(plain, partial), isTrue);
      expect(isSolved(plain, partial), isFalse);
    });

    test('an empty board is valid', () {
      expect(isValid(plain, Board.empty()), isTrue);
    });

    test('a full board breaking a constraint is not solved', () {
      // (0,0) and (0,1) are both stars in the solution.
      final puzzle = Puzzle(
        constraints: [Constraint(_p(0, 0), _p(0, 1), ConstraintType.different)],
      );
      expect(isSolved(puzzle, solution), isFalse);
    });

    test('a full board that changes a given is not solved', () {
      final puzzle = Puzzle(givens: {_p(0, 0): CellSymbol.moon});
      expect(isSolved(puzzle, solution), isFalse);
    });

    test('a full board that respects givens and marks is solved', () {
      final puzzle = Puzzle(
        givens: {_p(0, 0): CellSymbol.star, _p(5, 5): CellSymbol.star},
        constraints: [
          Constraint(_p(0, 0), _p(0, 1), ConstraintType.same),
          Constraint(_p(0, 1), _p(0, 2), ConstraintType.different),
        ],
      );
      expect(isSolved(puzzle, solution), isTrue);
    });
  });
}
