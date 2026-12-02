/// Core data model of a Binario (Tango-style) puzzle.
///
/// Pure Dart: this file must never import Flutter.
library;

/// Board edge length used by the game. Rules are written for any even size,
/// but the first release only ships 6x6 boards.
const int defaultBoardSize = 6;

/// The content of a single cell.
///
/// Named `CellSymbol` (not `Symbol`) to avoid clashing with `dart:core`'s
/// [Symbol] class.
enum CellSymbol {
  empty,
  star,
  moon;

  /// The other non-empty symbol. Returns [empty] for [empty].
  CellSymbol get opposite => switch (this) {
        CellSymbol.star => CellSymbol.moon,
        CellSymbol.moon => CellSymbol.star,
        CellSymbol.empty => CellSymbol.empty,
      };

  /// One-character code used by [Board.fromRows] and [Board.toString]:
  /// `S` = star, `M` = moon, `.` = empty.
  String get code => switch (this) {
        CellSymbol.star => 'S',
        CellSymbol.moon => 'M',
        CellSymbol.empty => '.',
      };

  /// Parses a code produced by [code]. Throws [FormatException] otherwise.
  static CellSymbol fromCode(String c) => switch (c) {
        'S' => CellSymbol.star,
        'M' => CellSymbol.moon,
        '.' => CellSymbol.empty,
        _ => throw FormatException('Unknown cell code: "$c"'),
      };
}

/// A (row, column) coordinate on the board, zero-based.
///
/// Has value equality so it can be used as a map key or in sets. Upper bounds
/// depend on the board size and are checked by [Board] and [Puzzle].
class CellPosition implements Comparable<CellPosition> {
  /// Creates a position. Throws [ArgumentError] for negative coordinates.
  CellPosition(this.row, this.col) {
    if (row < 0 || col < 0) {
      throw ArgumentError('Negative position: ($row, $col)');
    }
  }

  final int row;
  final int col;

  /// Whether this position lies on a board of edge length [size].
  bool isInside(int size) => row < size && col < size;

  /// Whether [other] shares an edge with this position (no diagonals).
  bool isAdjacentTo(CellPosition other) =>
      (row - other.row).abs() + (col - other.col).abs() == 1;

  /// Orders positions in reading order (row first, then column).
  @override
  int compareTo(CellPosition other) =>
      row != other.row ? row - other.row : col - other.col;

  @override
  bool operator ==(Object other) =>
      other is CellPosition && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

/// The kind of mark drawn between two adjacent cells.
enum ConstraintType {
  /// `=`: both cells must hold the same symbol.
  same,

  /// `×`: the cells must hold different symbols.
  different,
}

/// A `=` or `×` mark between two edge-adjacent cells.
///
/// The two positions are stored in reading order, so `Constraint(a, b, t)` and
/// `Constraint(b, a, t)` are equal.
class Constraint {
  /// Creates a constraint. Throws [ArgumentError] if the cells are not
  /// edge-adjacent.
  factory Constraint(CellPosition a, CellPosition b, ConstraintType type) {
    if (!a.isAdjacentTo(b)) {
      throw ArgumentError('Constraint cells must be adjacent: $a, $b');
    }
    return a.compareTo(b) < 0
        ? Constraint._(a, b, type)
        : Constraint._(b, a, type);
  }

  const Constraint._(this.first, this.second, this.type);

  /// The cell that comes first in reading order.
  final CellPosition first;

  /// The cell that comes second in reading order.
  final CellPosition second;

  final ConstraintType type;

  /// Whether the mark holds on [board]. A constraint touching an empty cell
  /// is never considered broken.
  bool isSatisfiedBy(Board board) {
    final a = board[first];
    final b = board[second];
    if (a == CellSymbol.empty || b == CellSymbol.empty) return true;
    return switch (type) {
      ConstraintType.same => a == b,
      ConstraintType.different => a != b,
    };
  }

  @override
  bool operator ==(Object other) =>
      other is Constraint &&
      other.first == first &&
      other.second == second &&
      other.type == type;

  @override
  int get hashCode => Object.hash(first, second, type);

  @override
  String toString() =>
      '$first ${type == ConstraintType.same ? '=' : 'x'} $second';
}

/// An immutable grid of symbols: the player's current state of the board.
///
/// Every "change" returns a new [Board], which keeps undo history and state
/// management (Riverpod) simple. Which cells are locked is a property of the
/// [Puzzle], not of the board.
class Board {
  /// Creates a board of edge length [size] with every cell empty.
  Board.empty([int size = defaultBoardSize])
      : this._(size, List.filled(size * size, CellSymbol.empty));

  /// Builds a board from text rows such as `['SM..', ...]`, using the codes of
  /// [CellSymbol.code]. Throws [FormatException] if the grid is not square.
  factory Board.fromRows(List<String> rows) {
    final size = rows.length;
    final cells = <CellSymbol>[];
    for (final row in rows) {
      if (row.length != size) {
        throw FormatException('Row "$row" does not have $size cells');
      }
      cells.addAll(row.split('').map(CellSymbol.fromCode));
    }
    return Board._(size, cells);
  }

  Board._(this.size, List<CellSymbol> cells)
      : _cells = List.unmodifiable(cells) {
    if (size <= 0 || size.isOdd) {
      throw ArgumentError('Board size must be a positive even number: $size');
    }
  }

  /// Edge length of the board.
  final int size;

  /// Cells in row-major order.
  final List<CellSymbol> _cells;

  /// The symbol at [pos]. Throws [RangeError] if [pos] is off the board.
  CellSymbol operator [](CellPosition pos) => _cells[_index(pos)];

  /// Returns a copy of this board with [pos] set to [symbol].
  Board withSymbol(CellPosition pos, CellSymbol symbol) {
    final cells = List.of(_cells);
    cells[_index(pos)] = symbol;
    return Board._(size, cells);
  }

  /// Whether no cell is empty.
  bool get isFull => !_cells.contains(CellSymbol.empty);

  /// All positions on the board, in reading order.
  Iterable<CellPosition> get positions sync* {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        yield CellPosition(r, c);
      }
    }
  }

  int _index(CellPosition pos) {
    if (!pos.isInside(size)) {
      throw RangeError('Position $pos is outside a $size x $size board');
    }
    return pos.row * size + pos.col;
  }

  @override
  bool operator ==(Object other) {
    if (other is! Board || other.size != size) return false;
    for (var i = 0; i < _cells.length; i++) {
      if (_cells[i] != other._cells[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(size, Object.hashAll(_cells));

  /// Rows joined by newlines, e.g. `SM..\n....`. Inverse of [Board.fromRows].
  @override
  String toString() => [
        for (var r = 0; r < size; r++)
          _cells.sublist(r * size, (r + 1) * size).map((s) => s.code).join(),
      ].join('\n');
}

/// The fixed definition of a level: board size, pre-filled (locked) cells and
/// the `=` / `×` marks. A puzzle never changes while it is being played.
class Puzzle {
  /// Creates a puzzle. Throws [ArgumentError] if a given cell is empty or off
  /// the board, or if a constraint touches a cell off the board.
  Puzzle({
    this.size = defaultBoardSize,
    Map<CellPosition, CellSymbol> givens = const {},
    List<Constraint> constraints = const [],
  })  : givens = Map.unmodifiable(givens),
        constraints = List.unmodifiable(constraints) {
    for (final MapEntry(:key, :value) in givens.entries) {
      if (!key.isInside(size)) {
        throw ArgumentError('Given $key is outside the board');
      }
      if (value == CellSymbol.empty) {
        throw ArgumentError('Given $key must not be empty');
      }
    }
    for (final c in constraints) {
      if (!c.first.isInside(size) || !c.second.isInside(size)) {
        throw ArgumentError('Constraint $c is outside the board');
      }
    }
  }

  final int size;

  /// Pre-filled cells the player cannot change.
  final Map<CellPosition, CellSymbol> givens;

  /// The `=` / `×` marks between adjacent cells.
  final List<Constraint> constraints;

  /// Whether the player is forbidden from changing [pos].
  bool isLocked(CellPosition pos) => givens.containsKey(pos);

  /// The board the player starts with: only the givens are filled in.
  Board initialBoard() {
    var board = Board.empty(size);
    for (final MapEntry(:key, :value) in givens.entries) {
      board = board.withSymbol(key, value);
    }
    return board;
  }

  /// Returns [board] with [pos] set to [symbol] as a player move.
  ///
  /// Throws [StateError] if [pos] is a locked given cell.
  Board place(Board board, CellPosition pos, CellSymbol symbol) {
    if (isLocked(pos)) {
      throw StateError('Cell $pos is locked');
    }
    return board.withSymbol(pos, symbol);
  }
}
