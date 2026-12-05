import 'package:binario/core/model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CellSymbol', () {
    test('opposite swaps star and moon, keeps empty', () {
      expect(CellSymbol.star.opposite, CellSymbol.moon);
      expect(CellSymbol.moon.opposite, CellSymbol.star);
      expect(CellSymbol.empty.opposite, CellSymbol.empty);
    });

    test('code round-trips and rejects unknown codes', () {
      for (final s in CellSymbol.values) {
        expect(CellSymbol.fromCode(s.code), s);
      }
      expect(() => CellSymbol.fromCode('X'), throwsFormatException);
    });
  });

  group('CellPosition', () {
    test('has value equality', () {
      expect(CellPosition(1, 2), CellPosition(1, 2));
      expect({CellPosition(1, 2), CellPosition(1, 2)}, hasLength(1));
      expect(CellPosition(1, 2), isNot(CellPosition(2, 1)));
    });

    test('rejects negative coordinates', () {
      expect(() => CellPosition(-1, 0), throwsArgumentError);
      expect(() => CellPosition(0, -1), throwsArgumentError);
    });

    test('adjacency is edge-only', () {
      final p = CellPosition(2, 2);
      expect(p.isAdjacentTo(CellPosition(2, 3)), isTrue);
      expect(p.isAdjacentTo(CellPosition(1, 2)), isTrue);
      expect(p.isAdjacentTo(CellPosition(3, 3)), isFalse);
      expect(p.isAdjacentTo(CellPosition(2, 4)), isFalse);
      expect(p.isAdjacentTo(p), isFalse);
    });

    test('isInside checks the upper bound', () {
      expect(CellPosition(5, 5).isInside(6), isTrue);
      expect(CellPosition(6, 0).isInside(6), isFalse);
    });
  });

  group('Constraint', () {
    test('rejects non-adjacent cells', () {
      expect(
        () => Constraint(
          CellPosition(0, 0),
          CellPosition(1, 1),
          ConstraintType.same,
        ),
        throwsArgumentError,
      );
    });

    test('is order-independent', () {
      final a = CellPosition(0, 0), b = CellPosition(0, 1);
      expect(
        Constraint(a, b, ConstraintType.same),
        Constraint(b, a, ConstraintType.same),
      );
      expect(Constraint(b, a, ConstraintType.same).first, a);
    });

    test('is satisfied when a cell is empty', () {
      final c = Constraint(
        CellPosition(0, 0),
        CellPosition(0, 1),
        ConstraintType.different,
      );
      expect(c.isSatisfiedBy(Board.fromRows(['S.', '..'])), isTrue);
    });

    test('same and different are checked on filled cells', () {
      final same = Constraint(
        CellPosition(0, 0),
        CellPosition(0, 1),
        ConstraintType.same,
      );
      final diff = Constraint(
        CellPosition(0, 0),
        CellPosition(0, 1),
        ConstraintType.different,
      );
      final equal = Board.fromRows(['SS', '..']);
      final unequal = Board.fromRows(['SM', '..']);
      expect(same.isSatisfiedBy(equal), isTrue);
      expect(same.isSatisfiedBy(unequal), isFalse);
      expect(diff.isSatisfiedBy(equal), isFalse);
      expect(diff.isSatisfiedBy(unequal), isTrue);
    });
  });

  group('Board', () {
    test('empty board has every cell empty', () {
      final board = Board.empty();
      expect(board.size, 6);
      expect(board.positions, hasLength(36));
      expect(
        board.positions.every((p) => board[p] == CellSymbol.empty),
        isTrue,
      );
      expect(board.isFull, isFalse);
    });

    test('withSymbol returns a new board and leaves the original alone', () {
      final original = Board.empty();
      final changed = original.withSymbol(CellPosition(1, 2), CellSymbol.moon);
      expect(changed[CellPosition(1, 2)], CellSymbol.moon);
      expect(original[CellPosition(1, 2)], CellSymbol.empty);
    });

    test('fromRows and toString round-trip', () {
      const rows = ['SM..', '..MS', 'S..M', 'MSSM'];
      final board = Board.fromRows(rows);
      expect(board[CellPosition(0, 1)], CellSymbol.moon);
      expect(board.toString(), rows.join('\n'));
    });

    test('rejects non-square, odd and malformed grids', () {
      expect(() => Board.fromRows(['SM', 'S']), throwsFormatException);
      expect(() => Board.fromRows(['S.M', '...', '...']), throwsArgumentError);
      expect(() => Board.fromRows(['SX', '..']), throwsFormatException);
    });

    test('off-board access throws RangeError', () {
      expect(() => Board.empty()[CellPosition(6, 0)], throwsRangeError);
    });

    test('has value equality', () {
      expect(Board.fromRows(['SM', '..']), Board.fromRows(['SM', '..']));
      expect(Board.fromRows(['SM', '..']), isNot(Board.fromRows(['MS', '..'])));
    });

    test('isFull is true only with no empty cell', () {
      expect(Board.fromRows(['SM', 'MS']).isFull, isTrue);
      expect(Board.fromRows(['SM', 'M.']).isFull, isFalse);
    });
  });

  group('Puzzle', () {
    final given = CellPosition(0, 0);
    final puzzle = Puzzle(givens: {given: CellSymbol.star});

    test('initial board contains only the givens', () {
      final board = puzzle.initialBoard();
      expect(board[given], CellSymbol.star);
      expect(board.positions.where((p) => board[p] != CellSymbol.empty), [
        given,
      ]);
    });

    test('locked cells cannot be changed', () {
      expect(puzzle.isLocked(given), isTrue);
      expect(
        () => puzzle.place(puzzle.initialBoard(), given, CellSymbol.moon),
        throwsStateError,
      );
    });

    test('free cells can be placed', () {
      final pos = CellPosition(0, 1);
      expect(puzzle.isLocked(pos), isFalse);
      final board = puzzle.place(puzzle.initialBoard(), pos, CellSymbol.moon);
      expect(board[pos], CellSymbol.moon);
    });

    test('rejects invalid givens and constraints', () {
      expect(
        () => Puzzle(givens: {CellPosition(6, 0): CellSymbol.star}),
        throwsArgumentError,
      );
      expect(
        () => Puzzle(givens: {CellPosition(0, 0): CellSymbol.empty}),
        throwsArgumentError,
      );
      expect(
        () => Puzzle(
          constraints: [
            Constraint(
              CellPosition(5, 5),
              CellPosition(5, 6),
              ConstraintType.same,
            ),
          ],
        ),
        throwsArgumentError,
      );
    });
  });
}
