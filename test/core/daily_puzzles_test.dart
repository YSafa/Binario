import 'package:binario/core/daily.dart';
import 'package:binario/core/daily_puzzles.dart';
import 'package:binario/core/logic_solver.dart';
import 'package:binario/core/model.dart';
import 'package:binario/core/rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const secret = 0x5EC12E7;
  final dec5 = DailyDay(2026, 12, 5);

  test('the same day and secret give the same puzzle', () {
    final a = generateDaily(dec5, secret), b = generateDaily(dec5, secret);
    expect(a.toJson(), b.toJson());
  });

  test('another secret or day gives another puzzle', () {
    final a = generateDaily(dec5, secret).toJson();
    expect(generateDaily(dec5, secret + 1).toJson(), isNot(a));
    expect(generateDaily(dec5.next, secret).toJson(), isNot(a));
  });

  test('difficulties follow their settings and mix roughly 20/55/25', () {
    final counts = {for (final d in DailyDifficulty.values) d: 0};
    var day = dec5;
    for (var i = 0; i < 60; i++, day = day.next) {
      final p = generateDaily(day, secret);
      counts[p.difficulty] = counts[p.difficulty]! + 1;
      final solved = solve(p.puzzle);
      expect(solved.status, SolveStatus.solved, reason: '${p.day}');
      expect(solved.board, p.solution);
      switch (p.difficulty) {
        case DailyDifficulty.easy:
          expect(p.puzzle.givens.length, greaterThanOrEqualTo(12));
          expect(
            solved.hardestTechnique!.index,
            lessThanOrEqualTo(Technique.constraint.index),
          );
        case DailyDifficulty.medium:
          expect(p.puzzle.givens.length, greaterThanOrEqualTo(9));
          expect(solved.hardestTechnique, isNot(Technique.lineAnalysis));
        case DailyDifficulty.hard:
          expect(solved.hardestTechnique, Technique.lineAnalysis);
      }
    }
    expect(counts.values.every((n) => n > 0), isTrue, reason: '$counts');
    expect(counts[DailyDifficulty.medium], greaterThan(20));
  });

  test('the solution is a valid full board that keeps the givens', () {
    final p = generateDaily(dec5, secret);
    expect(p.solution.isFull, isTrue);
    expect(isSolved(p.puzzle, p.solution), isTrue);
    for (final MapEntry(:key, :value) in p.puzzle.givens.entries) {
      expect(p.solution[key], value);
    }
  });

  test('JSON round trip keeps the puzzle and the solution', () {
    final p = generateDaily(dec5, secret);
    final back = DailyPuzzle.fromJson(p.toJson());
    expect(back.day, p.day);
    expect(back.difficulty, p.difficulty);
    expect(back.puzzle.givens, p.puzzle.givens);
    expect(back.puzzle.constraints.toSet(), p.puzzle.constraints.toSet());
    expect(back.solution, p.solution);
  });

  test('the public form has no solution', () {
    final p = generateDaily(dec5, secret);
    final json = p.toPublicJson();
    expect(json.containsKey('solution'), isFalse);
    expect(DailyPuzzle.fromJson(json).puzzle.givens, p.puzzle.givens);
  });

  test('board and constraint codes', () {
    final board = Board.fromRows(['SM', '.S']);
    expect(DailyPuzzle.boardCode(board), 'SM.S');
    expect(DailyPuzzle.boardFromCode('SM.S'), board);
    expect(() => DailyPuzzle.boardFromCode('SMS'), throwsFormatException);
    final c = Constraint(
      CellPosition(1, 2),
      CellPosition(1, 1),
      ConstraintType.different,
    );
    expect(DailyPuzzle.constraintCode(c), '1,1,1,2,x');
    expect(DailyPuzzle.constraintFromCode('1,1,1,2,x'), c);
    expect(
      () => DailyPuzzle.constraintFromCode('1,1,1,2,?'),
      throwsFormatException,
    );
  });
}
