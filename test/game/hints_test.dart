import 'package:binario/core/logic_solver.dart';
import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:binario/game/hints.dart';
import 'package:binario/ui/hint_text.dart';
import 'package:binario/ui/l10n.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

CellPosition _p(int r, int c) => CellPosition(r, c);

void main() {
  // Row 0 of the solution is SSMSMM; (0,0), (0,1) and (0,2) start empty.
  final level = testLevel(empty: {_p(0, 0), _p(0, 1), _p(0, 2)});
  final start = level.puzzle.initialBoard();

  test('no hint on a solved board', () {
    expect(findHint(level, testSolution), isNull);
  });

  test('a broken rule comes first', () {
    // MM + given M at (0,2)? (0,2) is empty; fill M M M -> three in a row.
    final board = start
        .withSymbol(_p(0, 0), CellSymbol.moon)
        .withSymbol(_p(0, 1), CellSymbol.moon)
        .withSymbol(_p(0, 2), CellSymbol.moon);
    final hint = findHint(level, board)!;
    expect(hint.kind, HintKind.ruleBroken);
    expect(hint.violation!.type, ViolationType.threeInARow);
    expect(hint.highlight, containsAll([_p(0, 0), _p(0, 1), _p(0, 2)]));
    expect(hint.canApply, isFalse);
  });

  test('a wrong cell without a broken rule comes next', () {
    // Rows 0 and 1 empty; (0,2) should be M, a star there breaks no rule yet.
    final open = testLevel(
      empty: {
        for (var c = 0; c < 6; c++) ...[_p(0, c), _p(1, c)],
      },
    );
    final board = open.puzzle.initialBoard().withSymbol(
      _p(0, 2),
      CellSymbol.star,
    );
    expect(findViolations(open.puzzle, board), isEmpty);
    final hint = findHint(open, board)!;
    expect(hint.kind, HintKind.wrongCell);
    expect(hint.target, _p(0, 2));
    expect(hint.symbol, CellSymbol.empty);
  });

  test('otherwise the next logical step, which matches the solution', () {
    final hint = findHint(level, start)!;
    expect(hint.kind, HintKind.deduction);
    expect(hint.deduction, isA<Deduction>());
    expect(hint.symbol, testSolution[hint.target!]);
    expect(hint.highlight, hint.deduction!.reasons.toSet());
  });

  test('every hint kind has text in every language', () {
    final broken = start
        .withSymbol(_p(0, 0), CellSymbol.moon)
        .withSymbol(_p(0, 1), CellSymbol.moon)
        .withSymbol(_p(0, 2), CellSymbol.moon);
    for (final code in languageNames.keys) {
      final s = lookupAppLocalizations(Locale(code));
      for (final b in [start, broken]) {
        final text = hintText(s, findHint(level, b)!, level.puzzle);
        expect(text, isNotEmpty, reason: code);
        expect(text, isNot(contains('{')), reason: code);
      }
    }
  });
}
