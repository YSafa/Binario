// ignore_for_file: avoid_print
// Average givens, difficulty score and share of whole-line analysis along
// the level curve, to tune lib/core/levels.dart. Run with:
// dart run tool/measure_curve.dart
import 'package:binario/core/levels.dart';
import 'package:binario/core/logic_solver.dart';

void main() {
  for (final (from, to) in [
    (11, 15),
    (16, 40),
    (41, 80),
    (81, 150),
    (151, 250),
  ]) {
    var givens = 0, score = 0, line = 0, n = 0, ch = 0, chScore = 0;
    for (var i = from; i <= to; i++) {
      final g = generateLevel(i);
      if (levelInfo(i).isChallenge) {
        ch++;
        chScore += g.difficulty.score;
        continue;
      }
      n++;
      givens += g.puzzle.givens.length;
      score += g.difficulty.score;
      if (g.difficulty.hardest == Technique.lineAnalysis) line++;
    }
    print(
      '$from-$to: normal givens ${(givens / n).toStringAsFixed(1)} '
      'score ${(score / n).toStringAsFixed(1)} lineAnalysis $line/$n'
      '${ch > 0 ? ' | challenge score ${(chScore / ch).toStringAsFixed(1)}' : ''}',
    );
  }
}
