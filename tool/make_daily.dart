// ignore_for_file: avoid_print
// Generates daily puzzles for upload to Firestore. Run with:
//   dart run tool/make_daily.dart [--from 2026-12-10] [--days 365] [--out FILE]
//
// Every run draws a fresh secret seed (never stored), so the puzzles cannot
// be computed from the source code. The output holds the solutions: it goes
// to build/ (git-ignored) and must not be committed or shared.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:binario/core/daily.dart';
import 'package:binario/core/daily_puzzles.dart';
import 'package:binario/core/logic_solver.dart';

void main(List<String> args) {
  final options = _parse(args);
  final from = options['from'] == null
      ? DailyDay.of(DateTime.now()).next
      : DailyDay.parse(options['from']!);
  final days = int.parse(options['days'] ?? '365');
  final out = options['out'] ?? 'build/daily/daily-${from.key}-$days.json';
  final secret = Random.secure().nextInt(1 << 32);

  final counts = {for (final d in DailyDifficulty.values) d: 0};
  final givens = {for (final d in DailyDifficulty.values) d: 0};
  final scores = {for (final d in DailyDifficulty.values) d: 0};
  var lineAnalysisInHard = 0;
  final puzzles = <Map<String, Object?>>[];
  final watch = Stopwatch()..start();
  var day = from;
  for (var i = 0; i < days; i++, day = day.next) {
    final p = generateDaily(day, secret);
    counts[p.difficulty] = counts[p.difficulty]! + 1;
    givens[p.difficulty] = givens[p.difficulty]! + p.puzzle.givens.length;
    scores[p.difficulty] = scores[p.difficulty]! + p.score!.score;
    if (p.difficulty == DailyDifficulty.hard &&
        p.score!.hardest == Technique.lineAnalysis) {
      lineAnalysisInHard++;
    }
    puzzles.add(p.toJson());
  }
  final last = day.previous;

  final file = File(out)..parent.createSync(recursive: true);
  file.writeAsStringSync(
    const JsonEncoder.withIndent(' ')
        .convert({'from': from.key, 'to': last.key, 'puzzles': puzzles}),
  );

  print(
    '${from.key} .. ${last.key}: $days puzzles '
    'in ${watch.elapsed.inSeconds} s -> $out',
  );
  for (final d in DailyDifficulty.values) {
    final n = counts[d]!;
    if (n == 0) continue;
    print(
      '  ${d.name.padRight(6)} $n (${(100 * n / days).round()}%), '
      'givens ${(givens[d]! / n).toStringAsFixed(1)}, '
      'score ${(scores[d]! / n).toStringAsFixed(1)}',
    );
  }
  print(
    '  hard puzzles needing line analysis: '
    '$lineAnalysisInHard/${counts[DailyDifficulty.hard]}',
  );
  print('The file contains solutions: do not commit or share it.');
}

/// Reads `--name value` pairs.
Map<String, String> _parse(List<String> args) {
  final result = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    if (!a.startsWith('--') || i + 1 >= args.length) {
      stderr.writeln(
        'Usage: dart run tool/make_daily.dart '
        '[--from YYYY-MM-DD] [--days N] [--out FILE]',
      );
      exit(64);
    }
    result[a.substring(2)] = args[++i];
  }
  return result;
}
