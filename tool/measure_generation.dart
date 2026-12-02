// ignore_for_file: avoid_print
// Measures how long level generation takes, to check it is fast enough to
// run when a level opens. Run with: dart run tool/measure_generation.dart
import 'package:binario/core/levels.dart';

void main() {
  const count = 200;
  final times = <int>[];
  final total = Stopwatch()..start();
  for (var n = 1; n <= count; n++) {
    final sw = Stopwatch()..start();
    generateLevel(n);
    times.add(sw.elapsedMicroseconds);
  }
  total.stop();
  times.sort();
  String ms(int us) => (us / 1000).toStringAsFixed(1);
  print('Levels 1-$count generated in ${total.elapsedMilliseconds} ms');
  print('median ${ms(times[count ~/ 2])} ms, '
      'p95 ${ms(times[(count * 0.95).floor()])} ms, max ${ms(times.last)} ms');
}
