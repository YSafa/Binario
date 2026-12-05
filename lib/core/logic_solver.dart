/// A human-style logic solver: finds one forced cell at a time, always using
/// the easiest technique that works, and records why the cell is forced.
///
/// Used by the hint system (show the next step), the generator (reject
/// puzzles that need guessing) and the difficulty scorer (which techniques
/// were needed and how many steps).
///
/// Deductions carry structured data only (technique and cells); turning them
/// into sentences is the UI's job, so this file stays language-agnostic.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'model.dart';
import 'rules.dart';

/// Deduction techniques, ordered from easiest to hardest. The order of the
/// values is the order in which the solver tries them.
enum Technique {
  /// Two equal symbols side by side: the cells at both ends of the pair must
  /// hold the opposite symbol (`SS` -> `MSSM`).
  pair,

  /// Two equal symbols with one gap: the gap must hold the opposite symbol
  /// (`S.S` -> `SMS`).
  sandwich,

  /// A `=` or `×` mark with one filled cell decides the other cell.
  constraint,

  /// A line already holds half of its cells as one symbol: every remaining
  /// empty cell gets the opposite symbol.
  lineFull,

  /// Every legal way to fill a single line (respecting the marks inside that
  /// line) puts the same symbol in this cell. Still pure logic, but it needs
  /// looking at the whole line at once, so it is the hardest technique.
  lineAnalysis,
}

/// One forced move: put [symbol] at [position], because of [technique].
class Deduction {
  const Deduction({
    required this.position,
    required this.symbol,
    required this.technique,
    required this.reasons,
    this.line,
    this.constraint,
  });

  /// The cell that is forced.
  final CellPosition position;

  /// The symbol the cell must hold.
  final CellSymbol symbol;

  /// The technique that proves it.
  final Technique technique;

  /// Filled cells the argument relies on; the hint UI highlights these.
  final List<CellPosition> reasons;

  /// The row or column the argument looks at, for [Technique.lineFull] and
  /// [Technique.lineAnalysis]; `null` otherwise.
  final List<CellPosition>? line;

  /// The mark used, for [Technique.constraint]; `null` otherwise.
  final Constraint? constraint;

  @override
  String toString() =>
      'Deduction(${technique.name}: $position = ${symbol.name}, '
      'because of $reasons)';
}

/// How a [solve] run ended.
enum SolveStatus {
  /// The board was filled completely without guessing.
  solved,

  /// No technique applies any more; finishing would need guessing (or the
  /// puzzle has more than one solution).
  stuck,

  /// The starting board already breaks a rule or contradicts itself.
  invalid,
}

/// The outcome of running the solver to the end.
class SolveResult {
  SolveResult(this.status, this.board, List<Deduction> steps)
    : steps = List.unmodifiable(steps);

  final SolveStatus status;

  /// The board after the last applied step.
  final Board board;

  /// Every step applied, in order.
  final List<Deduction> steps;

  bool get isSolved => status == SolveStatus.solved;

  /// The hardest technique used, or `null` if no step was needed.
  Technique? get hardestTechnique => steps.isEmpty
      ? null
      : steps
            .map((s) => s.technique)
            .reduce((a, b) => a.index >= b.index ? a : b);
}

/// Returns the easiest forced move on [board], or `null` if [board] breaks a
/// rule, is full, or no technique applies.
Deduction? nextDeduction(Puzzle puzzle, Board board) {
  if (board.isFull || !isValid(puzzle, board)) return null;
  final lines = boardLines(board.size);
  return _findPair(board, lines) ??
      _findSandwich(board, lines) ??
      _findConstraint(puzzle, board) ??
      _findLineFull(board, lines) ??
      _findLineAnalysis(puzzle, board, lines);
}

/// Applies [nextDeduction] repeatedly, starting from [from] (default: the
/// puzzle's initial board), until the board is full or no step is left.
SolveResult solve(Puzzle puzzle, {Board? from}) {
  var board = from ?? puzzle.initialBoard();
  if (!isValid(puzzle, board)) {
    return SolveResult(SolveStatus.invalid, board, const []);
  }
  final steps = <Deduction>[];
  while (!board.isFull) {
    final step = nextDeduction(puzzle, board);
    if (step == null) {
      // A line with no legal filling also yields no step; tell it apart.
      final status = _hasDeadLine(puzzle, board)
          ? SolveStatus.invalid
          : SolveStatus.stuck;
      return SolveResult(status, board, steps);
    }
    board = board.withSymbol(step.position, step.symbol);
    steps.add(step);
  }
  final status = isSolved(puzzle, board)
      ? SolveStatus.solved
      : SolveStatus.invalid;
  return SolveResult(status, board, steps);
}

Deduction? _findPair(Board board, List<List<CellPosition>> lines) {
  for (final line in lines) {
    for (var i = 0; i + 1 < line.length; i++) {
      final a = line[i], b = line[i + 1];
      final symbol = board[a];
      if (symbol == CellSymbol.empty || board[b] != symbol) continue;
      for (final end in [
        if (i > 0) line[i - 1],
        if (i + 2 < line.length) line[i + 2],
      ]) {
        if (board[end] == CellSymbol.empty) {
          return Deduction(
            position: end,
            symbol: symbol.opposite,
            technique: Technique.pair,
            reasons: [a, b],
          );
        }
      }
    }
  }
  return null;
}

Deduction? _findSandwich(Board board, List<List<CellPosition>> lines) {
  for (final line in lines) {
    for (var i = 0; i + 2 < line.length; i++) {
      final a = line[i], gap = line[i + 1], b = line[i + 2];
      final symbol = board[a];
      if (symbol != CellSymbol.empty &&
          board[b] == symbol &&
          board[gap] == CellSymbol.empty) {
        return Deduction(
          position: gap,
          symbol: symbol.opposite,
          technique: Technique.sandwich,
          reasons: [a, b],
        );
      }
    }
  }
  return null;
}

Deduction? _findConstraint(Puzzle puzzle, Board board) {
  for (final c in puzzle.constraints) {
    final first = board[c.first], second = board[c.second];
    final CellPosition known, unknown;
    if (first != CellSymbol.empty && second == CellSymbol.empty) {
      (known, unknown) = (c.first, c.second);
    } else if (first == CellSymbol.empty && second != CellSymbol.empty) {
      (known, unknown) = (c.second, c.first);
    } else {
      continue;
    }
    final symbol = c.type == ConstraintType.same
        ? board[known]
        : board[known].opposite;
    return Deduction(
      position: unknown,
      symbol: symbol,
      technique: Technique.constraint,
      reasons: [known],
      constraint: c,
    );
  }
  return null;
}

Deduction? _findLineFull(Board board, List<List<CellPosition>> lines) {
  for (final line in lines) {
    final empty = line.where((p) => board[p] == CellSymbol.empty);
    if (empty.isEmpty) continue;
    for (final symbol in [CellSymbol.star, CellSymbol.moon]) {
      final filled = line.where((p) => board[p] == symbol).toList();
      if (filled.length == line.length ~/ 2) {
        return Deduction(
          position: empty.first,
          symbol: symbol.opposite,
          technique: Technique.lineFull,
          reasons: filled,
          line: line,
        );
      }
    }
  }
  return null;
}

Deduction? _findLineAnalysis(
  Puzzle puzzle,
  Board board,
  List<List<CellPosition>> lines,
) {
  for (final line in lines) {
    final fills = _legalLineFills(puzzle, board, line);
    if (fills.isEmpty) continue; // Dead line: no deduction is possible.
    for (var i = 0; i < line.length; i++) {
      if (board[line[i]] != CellSymbol.empty) continue;
      final symbol = fills.first[i];
      if (fills.every((f) => f[i] == symbol)) {
        return Deduction(
          position: line[i],
          symbol: symbol,
          technique: Technique.lineAnalysis,
          reasons: [
            for (final p in line)
              if (board[p] != CellSymbol.empty) p,
          ],
          line: line,
        );
      }
    }
  }
  return null;
}

/// Whether some line with empty cells has no legal filling at all.
bool _hasDeadLine(Puzzle puzzle, Board board) => boardLines(board.size).any(
  (line) =>
      line.any((p) => board[p] == CellSymbol.empty) &&
      _legalLineFills(puzzle, board, line).isEmpty,
);

/// Every complete filling of [line] that keeps its filled cells, has no run
/// of three, is balanced, and respects the marks lying entirely inside the
/// line. Each filling is a list of symbols in line order.
List<List<CellSymbol>> _legalLineFills(
  Puzzle puzzle,
  Board board,
  List<CellPosition> line,
) {
  final indexOf = {for (var i = 0; i < line.length; i++) line[i]: i};
  final innerMarks = [
    for (final c in puzzle.constraints)
      if (indexOf.containsKey(c.first) && indexOf.containsKey(c.second))
        (indexOf[c.first]!, indexOf[c.second]!, c.type),
  ];
  final half = line.length ~/ 2;
  final current = [for (final p in line) board[p]];
  final results = <List<CellSymbol>>[];

  void fill(int i, int stars, int moons) {
    if (stars > half || moons > half) return;
    if (i == line.length) {
      results.add(List.of(current));
      return;
    }
    final fixed = board[line[i]];
    final options = fixed == CellSymbol.empty
        ? const [CellSymbol.star, CellSymbol.moon]
        : [fixed];
    for (final s in options) {
      current[i] = s;
      final makesRun = i >= 2 && current[i - 1] == s && current[i - 2] == s;
      final breaksMark = innerMarks.any((m) {
        final (a, b, type) = m;
        if (b != i) return false;
        return type == ConstraintType.same ? current[a] != s : current[a] == s;
      });
      if (!makesRun && !breaksMark) {
        fill(
          i + 1,
          stars + (s == CellSymbol.star ? 1 : 0),
          moons + (s == CellSymbol.moon ? 1 : 0),
        );
      }
    }
    current[i] = fixed;
  }

  fill(0, 0, 0);
  return results;
}
