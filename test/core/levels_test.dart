import 'package:binario/core/levels.dart';
import 'package:binario/core/logic_solver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('rejects level numbers below 1', () {
    expect(() => levelInfo(0), throwsRangeError);
  });

  test('levels have distinct, stable seeds', () {
    final seeds = {for (var n = 1; n <= 200; n++) levelInfo(n).seed};
    expect(seeds, hasLength(200));
    expect(levelInfo(57).seed, levelInfo(57).seed);
  });

  test('hard levels are 10, 15, 20, ...', () {
    final hard = [
      for (var n = 1; n <= 30; n++)
        if (levelInfo(n).isHard) n,
    ];
    expect(hard, [10, 15, 20, 25, 30]);
  });

  test('the same level number always gives the same puzzle', () {
    final a = generateLevel(12), b = generateLevel(12);
    expect(a.solution, b.solution);
    expect(a.puzzle.givens, b.puzzle.givens);
    expect(a.puzzle.constraints, b.puzzle.constraints);
  });

  test('difficulty follows the curve', () {
    for (var n = 1; n <= 40; n++) {
      final level = levelInfo(n);
      final g = generateLevel(n);
      final hardest = g.difficulty.hardest!;
      expect(solve(g.puzzle).isSolved, isTrue, reason: 'level $n');
      if (level.isHard) {
        expect(hardest, Technique.lineAnalysis, reason: 'level $n');
      } else if (n <= 5) {
        expect(hardest.index, lessThanOrEqualTo(Technique.constraint.index),
            reason: 'level $n');
      } else if (n <= 20) {
        expect(hardest.index, lessThanOrEqualTo(Technique.lineFull.index),
            reason: 'level $n');
      }
    }
  });
}
