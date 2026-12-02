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

  test('the line analysis chance grows from 15 % to 85 %', () {
    expect(lineAnalysisChance(20), 0);
    expect(lineAnalysisChance(21), 15);
    expect(lineAnalysisChance(51), 45);
    expect(lineAnalysisChance(91), 85);
    expect(lineAnalysisChance(500), 85);
  });

  test('normal levels need line analysis more often later on', () {
    double share(int from, int to) {
      var normal = 0, analysis = 0;
      for (var n = from; n <= to; n++) {
        if (levelInfo(n).isHard) continue;
        normal++;
        if (generateLevel(n).difficulty.hardest == Technique.lineAnalysis) {
          analysis++;
        }
      }
      return analysis / normal;
    }

    expect(share(21, 60), lessThan(share(121, 160)));
  });

  test('hard levels score higher than the normal levels around them', () {
    var hard = 0, hardCount = 0, normal = 0, normalCount = 0;
    for (var n = 21; n <= 80; n++) {
      final score = generateLevel(n).difficulty.score;
      if (levelInfo(n).isHard) {
        hard += score;
        hardCount++;
      } else {
        normal += score;
        normalCount++;
      }
    }
    expect(hard / hardCount, greaterThan(normal / normalCount + 10));
  });
}
