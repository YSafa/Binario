import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:binario/game/economy.dart';
import 'package:binario/game/tutorial.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tutorial = Tutorial();
  final steps = tutorial.steps.where((s) => s.target != null).toList();

  test('the solution is valid and the start board breaks no rule', () {
    expect(isSolved(tutorial.puzzle, tutorial.solution), isTrue);
    expect(isValid(tutorial.puzzle, tutorial.startBoard()), isTrue);
  });

  test('every lesson asks for the solution symbol', () {
    for (final step in steps) {
      expect(step.symbol, tutorial.solution[step.target!], reason: '$step');
    }
  });

  test('doing all lessons in order leaves only lesson mistakes empty', () {
    var board = tutorial.startBoard();
    for (final step in steps) {
      // The lesson's mistakes appear, its helper takes them back.
      step.wrong.forEach((p, s) => board = board.withSymbol(p, s));
      if (step.helper != Helper.hint) {
        for (final p in step.wrong.keys) {
          board = board.withSymbol(p, CellSymbol.empty);
        }
      }
      expect(board[step.target!], CellSymbol.empty);
      board = board.withSymbol(step.target!, step.symbol!);
    }
    final empty = {
      for (final p in board.positions)
        if (board[p] == CellSymbol.empty) p,
    };
    final mistakesOnly = {
      for (final s in steps) ...s.wrong.keys,
    }.difference({for (final s in steps) s.target!});
    expect(empty, mistakesOnly, reason: 'the end fills these');
    expect(tutorial.steps.last.kind, TutorialStepKind.finish);
  });

  test('each helper is taught once, with real mistakes to take back', () {
    expect(
      [for (final s in steps) ?s.helper],
      [Helper.hint, Helper.undo, Helper.rewind],
    );
    for (final step in steps) {
      step.wrong.forEach((p, s) {
        expect(s, isNot(tutorial.solution[p]), reason: '$p is a mistake');
      });
    }
  });

  TutorialStep stepOf(TutorialStepKind kind) =>
      steps.firstWhere((s) => s.kind == kind);

  test('the pair lesson points at two equal neighbours of the target', () {
    final step = stepOf(TutorialStepKind.pair);
    final board = tutorial.startBoard();
    final pair = step.highlight.toList()..sort();
    expect(pair, hasLength(2));
    expect(pair[0].isAdjacentTo(pair[1]), isTrue);
    expect(pair.any((p) => p.isAdjacentTo(step.target!)), isTrue);
    for (final p in pair) {
      expect(board[p], step.symbol!.opposite);
    }
  });

  test('the line lesson points at three opposite symbols in its row', () {
    final step = stepOf(TutorialStepKind.lineFull);
    final board = tutorial.startBoard();
    expect(step.highlight, hasLength(3));
    for (final p in step.highlight) {
      expect(p.row, step.target!.row);
      expect(board[p], step.symbol!.opposite);
    }
  });

  test('the mark lesson uses a = mark next to the target', () {
    final step = stepOf(TutorialStepKind.constraint);
    final neighbour = step.highlight.single;
    final mark = tutorial.puzzle.constraints.single;
    expect({mark.first, mark.second}, {step.target, neighbour});
    expect(mark.type, ConstraintType.same);
    expect(tutorial.startBoard()[neighbour], step.symbol);
  });
}
