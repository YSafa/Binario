/// Rule checking for Binario boards: which rules are broken, by which cells,
/// and whether a board is solved.
///
/// The rules (a binary puzzle, like Takuzu, with = and × clues):
/// 1. No three equal symbols next to each other in a row or column.
/// 2. Each row and column holds the same number of stars and moons, so a line
///    may never contain more than `size / 2` of one symbol.
/// 3. Cells joined by `=` hold the same symbol; cells joined by `×` differ.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'model.dart';

/// Which rule a [Violation] breaks.
enum ViolationType {
  /// Three or more equal symbols side by side in a row or column.
  threeInARow,

  /// A row or column holds more than half of its cells as one symbol.
  tooManyInLine,

  /// A `=` or `×` mark is not respected.
  constraintBroken,
}

/// One broken rule together with the cells that break it, so the UI can
/// highlight them and the hint system can point at them.
class Violation {
  /// Creates a violation. [cells] are stored sorted in reading order.
  Violation(this.type, Iterable<CellPosition> cells)
    : cells = List.unmodifiable(cells.toList()..sort());

  final ViolationType type;

  /// The cells involved, in reading order.
  final List<CellPosition> cells;

  @override
  bool operator ==(Object other) {
    if (other is! Violation ||
        other.type != type ||
        other.cells.length != cells.length) {
      return false;
    }
    for (var i = 0; i < cells.length; i++) {
      if (cells[i] != other.cells[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(type, Object.hashAll(cells));

  @override
  String toString() => 'Violation(${type.name}, $cells)';
}

/// Every row and column of a board of edge length [size], each as its cell
/// positions in order. Rows come first, then columns.
List<List<CellPosition>> boardLines(int size) => [
  for (var r = 0; r < size; r++)
    [for (var c = 0; c < size; c++) CellPosition(r, c)],
  for (var c = 0; c < size; c++)
    [for (var r = 0; r < size; r++) CellPosition(r, c)],
];

/// Lists every rule broken on [board] for [puzzle].
///
/// Empty cells never cause a violation, so a partially filled board is
/// checked only on what has been placed so far. Each run of three or more
/// equal symbols is reported once, covering the whole run.
List<Violation> findViolations(Puzzle puzzle, Board board) {
  final violations = <Violation>[];
  for (final line in boardLines(board.size)) {
    violations
      ..addAll(_runViolations(board, line))
      ..addAll(_countViolations(board, line));
  }
  for (final constraint in puzzle.constraints) {
    if (!constraint.isSatisfiedBy(board)) {
      violations.add(
        Violation(ViolationType.constraintBroken, [
          constraint.first,
          constraint.second,
        ]),
      );
    }
  }
  return violations;
}

/// Whether [board] breaks no rule (it may still have empty cells).
bool isValid(Puzzle puzzle, Board board) =>
    findViolations(puzzle, board).isEmpty;

/// Whether [board] is a finished, correct solution of [puzzle]: full, no rule
/// broken and every given cell still holds its given symbol.
bool isSolved(Puzzle puzzle, Board board) {
  if (board.size != puzzle.size || !board.isFull) return false;
  for (final MapEntry(:key, :value) in puzzle.givens.entries) {
    if (board[key] != value) return false;
  }
  return isValid(puzzle, board);
}

/// Finds runs of three or more equal, non-empty symbols in [line].
Iterable<Violation> _runViolations(Board board, List<CellPosition> line) sync* {
  var start = 0;
  while (start < line.length) {
    final symbol = board[line[start]];
    var end = start + 1;
    while (end < line.length && board[line[end]] == symbol) {
      end++;
    }
    if (symbol != CellSymbol.empty && end - start >= 3) {
      yield Violation(ViolationType.threeInARow, line.sublist(start, end));
    }
    start = end;
  }
}

/// Reports a symbol that fills more than half of [line].
Iterable<Violation> _countViolations(
  Board board,
  List<CellPosition> line,
) sync* {
  final limit = line.length ~/ 2;
  for (final symbol in [CellSymbol.star, CellSymbol.moon]) {
    final cells = line.where((p) => board[p] == symbol).toList();
    if (cells.length > limit) {
      yield Violation(ViolationType.tooManyInLine, cells);
    }
  }
}
