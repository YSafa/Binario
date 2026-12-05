import '../core/logic_solver.dart';
import '../core/model.dart';
import '../core/rules.dart';
import '../game/hints.dart';
import 'l10n.dart';

/// Turns a [Hint] into an explanation for the hint panel, in the language of
/// [s].
///
/// Kept apart from the core so the solver stays language-agnostic: the core
/// says which rule or technique applies, the messages in `lib/l10n` say it.
String hintText(AppLocalizations s, Hint hint, Puzzle puzzle) {
  switch (hint.kind) {
    case HintKind.ruleBroken:
      final v = hint.violation!;
      return switch (v.type) {
        ViolationType.threeInARow => s.hintThreeInARow,
        ViolationType.tooManyInLine => s.hintTooManyInLine(_line(v.cells)),
        ViolationType.constraintBroken =>
          _markOf(puzzle, v.cells) == ConstraintType.same
              ? s.hintSameBroken
              : s.hintDifferentBroken,
      };
    case HintKind.wrongCell:
      return s.hintWrongCell;
    case HintKind.reveal:
      return s.hintReveal(_symbol(hint.symbol!));
    case HintKind.deduction:
      return _deductionText(s, hint.deduction!);
  }
}

String _deductionText(AppLocalizations s, Deduction d) {
  final symbol = _symbol(d.symbol);
  final other = _symbol(d.symbol.opposite);
  return switch (d.technique) {
    Technique.pair => s.hintPair(symbol, other),
    Technique.sandwich => s.hintSandwich(symbol, other),
    Technique.constraint =>
      d.constraint!.type == ConstraintType.same
          ? s.hintConstraintSame(symbol)
          : s.hintConstraintDifferent(symbol, other),
    Technique.lineFull => s.hintLineFull(_line(d.line!), symbol, other),
    Technique.lineAnalysis => s.hintLineAnalysis(_line(d.line!), symbol),
  };
}

/// The select key the messages use for a symbol: `star` or `moon`.
String _symbol(CellSymbol symbol) =>
    symbol == CellSymbol.star ? 'star' : 'moon';

/// The select key the messages use for a line: `row` or `column`.
String _line(List<CellPosition> cells) =>
    cells.length < 2 || cells.first.row == cells.last.row ? 'row' : 'column';

ConstraintType? _markOf(Puzzle puzzle, List<CellPosition> cells) {
  for (final c in puzzle.constraints) {
    if (cells.contains(c.first) && cells.contains(c.second)) return c.type;
  }
  return null;
}
