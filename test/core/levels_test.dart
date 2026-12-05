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

  test('challenge levels: 25, 35, 45, then every 5th, 4th, 3rd', () {
    List<int> challenges(int from, int to) => [
      for (var n = from; n <= to; n++)
        if (isChallengeLevel(n)) n,
    ];
    expect(challenges(1, 24), isEmpty);
    expect(challenges(1, 70), [25, 35, 45, 50, 55, 60, 65, 70]);
    expect(challenges(96, 112), [100, 104, 108, 112]);
    expect(challenges(196, 209), [196, 200, 203, 206, 209]);
    expect(levelInfo(25).isChallenge, isTrue);
    expect(levelInfo(26).isChallenge, isFalse);
  });

  test('the same level number always gives the same puzzle', () {
    final a = generateLevel(12), b = generateLevel(12);
    expect(a.solution, b.solution);
    expect(a.puzzle.givens, b.puzzle.givens);
    expect(a.puzzle.constraints, b.puzzle.constraints);
  });

  test('the first levels are gentle: many givens, easy techniques', () {
    for (var n = 1; n <= 10; n++) {
      final g = generateLevel(n);
      final (minGivens, maxTechnique) = switch (n) {
        <= 3 => (18, Technique.sandwich),
        <= 6 => (15, Technique.constraint),
        _ => (12, Technique.lineFull),
      };
      expect(solve(g.puzzle).isSolved, isTrue, reason: 'level $n');
      expect(
        g.puzzle.givens.length,
        greaterThanOrEqualTo(minGivens),
        reason: 'level $n',
      );
      expect(
        g.difficulty.hardest!.index,
        lessThanOrEqualTo(maxTechnique.index),
        reason: 'level $n',
      );
    }
  });

  test('no whole-line analysis before level 51 except in challenges', () {
    for (var n = 11; n <= 50; n++) {
      final g = generateLevel(n);
      expect(solve(g.puzzle).isSolved, isTrue, reason: 'level $n');
      if (isChallengeLevel(n)) {
        expect(
          g.difficulty.hardest,
          Technique.lineAnalysis,
          reason: 'level $n',
        );
      } else {
        expect(
          g.difficulty.hardest!.index,
          lessThanOrEqualTo(Technique.lineFull.index),
          reason: 'level $n',
        );
        expect(
          g.puzzle.givens.length,
          greaterThanOrEqualTo(n <= 15 ? 11 : 9),
          reason: 'level $n keeps a fuller board',
        );
      }
    }
  });

  test('the line analysis chance grows slowly from level 51', () {
    expect(lineAnalysisChance(50), 0);
    expect(lineAnalysisChance(51), 10);
    expect(lineAnalysisChance(71), 20);
    expect(lineAnalysisChance(131), 50);
    expect(lineAnalysisChance(500), 50);
    for (var n = 51; n <= 70; n++) {
      if (isChallengeLevel(n)) continue;
      expect(generateLevel(n).puzzle.givens.length, greaterThanOrEqualTo(8));
    }
  });

  test('normal levels need line analysis more often later on', () {
    double share(int from, int to) {
      var normal = 0, analysis = 0;
      for (var n = from; n <= to; n++) {
        if (isChallengeLevel(n)) continue;
        normal++;
        if (generateLevel(n).difficulty.hardest == Technique.lineAnalysis) {
          analysis++;
        }
      }
      return analysis / normal;
    }

    expect(share(41, 80), lessThan(share(161, 200)));
  });

  test('challenge levels score higher than the normal levels around them', () {
    var hard = 0, hardCount = 0, normal = 0, normalCount = 0;
    for (var n = 41; n <= 100; n++) {
      final score = generateLevel(n).difficulty.score;
      if (isChallengeLevel(n)) {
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
