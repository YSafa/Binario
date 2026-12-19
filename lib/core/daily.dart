/// Rules of the daily puzzle: which UTC day it is, the difficulty mix, the
/// streak with its freezes, and how results are ranked.
///
/// The server (Firebase) is the authority for streaks and rankings; this file
/// is the specification it mirrors, and what the offline fake service uses.
///
/// Pure Dart: this file must never import Flutter.
library;

import 'seeded_random.dart';

/// One daily-puzzle day. Days start at 00:00 UTC for every player.
class DailyDay implements Comparable<DailyDay> {
  /// The day with the given UTC calendar date.
  DailyDay(int year, int month, int day)
    : _date = DateTime.utc(year, month, day);

  /// The UTC day that contains [instant] (any time zone).
  factory DailyDay.of(DateTime instant) {
    final utc = instant.toUtc();
    return DailyDay(utc.year, utc.month, utc.day);
  }

  /// Parses a [key] such as `2026-12-05`.
  factory DailyDay.parse(String key) {
    final parts = key.split('-');
    if (parts.length != 3) throw FormatException('Bad day key', key);
    return DailyDay(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  /// Midnight UTC at the start of this day.
  final DateTime _date;

  /// When this day starts (00:00 UTC).
  DateTime get start => _date;

  /// When the next day starts.
  DateTime get end => next.start;

  /// Stable id such as `2026-12-05`, used as the server document id.
  String get key =>
      '${_date.year.toString().padLeft(4, '0')}-'
      '${_date.month.toString().padLeft(2, '0')}-'
      '${_date.day.toString().padLeft(2, '0')}';

  /// The following day.
  DailyDay get next => DailyDay(_date.year, _date.month, _date.day + 1);

  /// The day before.
  DailyDay get previous => DailyDay(_date.year, _date.month, _date.day - 1);

  /// Whole days from this day to [other] (negative if [other] is earlier).
  /// Exact, since UTC has no daylight saving.
  int daysUntil(DailyDay other) => other._date.difference(_date).inDays;

  /// Time left at [now] until the next day starts (zero once it has).
  Duration timeLeft(DateTime now) {
    final left = end.difference(now.toUtc());
    return left.isNegative ? Duration.zero : left;
  }

  /// Whether a result for a puzzle of this day may still be sent at [now].
  /// A player who started just before midnight gets [DailyRules.lateWindow]
  /// to finish; the rankings and prizes are final after that.
  bool acceptsResultAt(DateTime now) =>
      now.toUtc().isBefore(end.add(DailyRules.lateWindow));

  @override
  int compareTo(DailyDay other) => _date.compareTo(other._date);

  @override
  bool operator ==(Object other) => other is DailyDay && other._date == _date;

  @override
  int get hashCode => _date.hashCode;

  @override
  String toString() => key;
}

/// The fixed numbers of the daily rules (dust amounts live in
/// `game/economy.dart`).
abstract final class DailyRules {
  /// After a day ends, results of that day are still accepted this long.
  static const lateWindow = Duration(hours: 1);

  /// How much longer than the time since the start a sent play time may be
  /// (the phone's and the server's clocks differ a little).
  static const clockSlack = Duration(seconds: 5);

  /// A streak reward is given every this many streak days.
  static const weekLength = 7;

  /// Most freezes a player can hold.
  static const maxFreezes = 2;

  /// Freezes a new player starts with.
  static const startFreezes = 1;

  /// Solved dailies that earn one freeze back (counted only while the player
  /// holds fewer than [maxFreezes]).
  static const solvesPerFreeze = 14;

  /// How many players of a day win a prize.
  static const prizePlaces = 3;

  /// How many players the leaderboard screen lists above the player's own
  /// row.
  static const leaderboardTop = 100;

  /// How many players the daily win screen lists (a short preview).
  static const winBoxTop = 5;

  /// Shortest and longest profile name.
  static const nameMinLength = 3;
  static const nameMaxLength = 16;

  static final _namePattern = RegExp(
    r'^[\p{L}\p{M}\p{N}]+( [\p{L}\p{M}\p{N}]+)*$',
    unicode: true,
  );

  /// Whether [name] can be a profile name: [nameMinLength] to
  /// [nameMaxLength] letters (any alphabet, with their accents) or digits,
  /// with single spaces between words. Pass the trimmed name.
  static bool isValidName(String name) =>
      name.runes.length >= nameMinLength &&
      name.runes.length <= nameMaxLength &&
      _namePattern.hasMatch(name);
}

/// How hard a daily puzzle is. Each day's difficulty is drawn at random:
/// 20% easy, 55% medium, 25% hard.
enum DailyDifficulty {
  easy(20),
  medium(55),
  hard(25);

  const DailyDifficulty(this.percent);

  /// Chance of this difficulty, in percent (all add up to 100).
  final int percent;

  /// Draws a difficulty from [random] with the chances above.
  static DailyDifficulty pick(SeededRandom random) {
    var roll = random.nextInt(100);
    for (final d in values) {
      if (roll < d.percent) return d;
      roll -= d.percent;
    }
    throw StateError('Difficulty percents must add up to 100');
  }
}

/// A player's daily streak: consecutive days solved, kept alive across missed
/// days by freezes. A frozen day keeps the streak but does not add to it.
class DailyStreak {
  const DailyStreak({
    this.count = 0,
    this.lastDay,
    this.freezes = DailyRules.startFreezes,
    this.solvesTowardFreeze = 0,
  });

  /// A new player's streak.
  static const initial = DailyStreak();

  /// Streak length in days.
  final int count;

  /// The last day the streak covers (solved, or saved by a freeze); `null`
  /// before the first solve and after the streak broke.
  final DailyDay? lastDay;

  /// Freezes held, `0..DailyRules.maxFreezes`.
  final int freezes;

  /// Solves counted toward the next free freeze.
  final int solvesTowardFreeze;

  /// The streak as it stands on [today]: days missed since [lastDay] (not
  /// counting today, which can still be solved) use up freezes; if there are
  /// not enough, the streak breaks and keeps its freezes.
  DailyStreak settle(DailyDay today) {
    final last = lastDay;
    if (last == null) return this;
    final missed = last.daysUntil(today) - 1;
    if (missed <= 0) return this;
    if (missed <= freezes) {
      return _copy(freezes: freezes - missed, lastDay: today.previous);
    }
    return DailyStreak(
      freezes: freezes,
      solvesTowardFreeze: solvesTowardFreeze,
    );
  }

  /// The streak after solving [day]'s puzzle. Solving the same day twice
  /// changes nothing (see [DailySolve.repeated]).
  DailySolve solve(DailyDay day) {
    final settled = settle(day);
    if (settled.lastDay == day) return DailySolve(settled, repeated: true);
    final count = settled.lastDay == day.previous ? settled.count + 1 : 1;
    var freezes = settled.freezes;
    var toward = settled.solvesTowardFreeze;
    if (freezes < DailyRules.maxFreezes) {
      toward++;
      if (toward >= DailyRules.solvesPerFreeze) {
        freezes++;
        toward = 0;
      }
    }
    return DailySolve(
      DailyStreak(
        count: count,
        lastDay: day,
        freezes: freezes,
        solvesTowardFreeze: toward,
      ),
      weekCompleted: count % DailyRules.weekLength == 0,
    );
  }

  /// Whether one more freeze can be bought.
  bool get canAddFreeze => freezes < DailyRules.maxFreezes;

  /// The streak with one bought freeze added.
  DailyStreak withFreezeAdded() {
    if (!canAddFreeze) throw StateError('Already holding the most freezes');
    return _copy(freezes: freezes + 1);
  }

  DailyStreak _copy({int? freezes, DailyDay? lastDay}) => DailyStreak(
    count: count,
    lastDay: lastDay ?? this.lastDay,
    freezes: freezes ?? this.freezes,
    solvesTowardFreeze: solvesTowardFreeze,
  );

  Map<String, Object?> toJson() => {
    'count': count,
    'lastDay': lastDay?.key,
    'freezes': freezes,
    'solvesTowardFreeze': solvesTowardFreeze,
  };

  factory DailyStreak.fromJson(Map<String, Object?> json) {
    final last = json['lastDay'] as String?;
    return DailyStreak(
      count: json['count'] as int? ?? 0,
      lastDay: last == null ? null : DailyDay.parse(last),
      freezes: json['freezes'] as int? ?? DailyRules.startFreezes,
      solvesTowardFreeze: json['solvesTowardFreeze'] as int? ?? 0,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is DailyStreak &&
      other.count == count &&
      other.lastDay == lastDay &&
      other.freezes == freezes &&
      other.solvesTowardFreeze == solvesTowardFreeze;

  @override
  int get hashCode => Object.hash(count, lastDay, freezes, solvesTowardFreeze);

  @override
  String toString() =>
      'DailyStreak(count: $count, lastDay: $lastDay, freezes: $freezes, '
      'toward: $solvesTowardFreeze)';
}

/// What solving a daily puzzle did to the streak.
class DailySolve {
  const DailySolve(
    this.streak, {
    this.weekCompleted = false,
    this.repeated = false,
  });

  /// The streak afterwards.
  final DailyStreak streak;

  /// Whether this solve completed a streak week (7, 14, 21... days).
  final bool weekCompleted;

  /// Whether the day had already been solved (nothing changed, no reward).
  final bool repeated;
}

/// One player's result for one day, ranked by time, then moves, then helpers
/// used, then who sent it first. Lower is better in every field.
class DailyResult implements Comparable<DailyResult> {
  const DailyResult({
    required this.seconds,
    required this.moves,
    required this.helpers,
    required this.submittedAt,
  });

  /// Whole seconds of play. The clock stops while the player is away from
  /// the puzzle, so the app measures it; the server only accepts it if it is
  /// not longer than the time since the attempt started.
  final int seconds;

  /// Moves made (consecutive taps on one cell count as one).
  final int moves;

  /// Hints plus undos used.
  final int helpers;

  /// When the server received the result.
  final DateTime submittedAt;

  @override
  int compareTo(DailyResult other) {
    var c = seconds.compareTo(other.seconds);
    if (c != 0) return c;
    c = moves.compareTo(other.moves);
    if (c != 0) return c;
    c = helpers.compareTo(other.helpers);
    if (c != 0) return c;
    return submittedAt.compareTo(other.submittedAt);
  }

  /// A string that sorts like [compareTo] apart from the last tie-break (who
  /// sent first), e.g. `000412-0031-002`; see [scoreKeyOf].
  String get scoreKey => scoreKeyOf(seconds, moves, helpers);

  /// The score key of a result before it is sent (the server adds the time
  /// it arrived). One indexed field lets the database order and count
  /// results; equal keys are ordered by arrival. Fields are zero-padded and
  /// clamped to 6, 4 and 3 digits.
  static String scoreKeyOf(int seconds, int moves, int helpers) =>
      '${_pad(seconds, 6)}-${_pad(moves, 4)}-${_pad(helpers, 3)}';

  static String _pad(int value, int width) {
    final max = int.parse('9' * width);
    return value.clamp(0, max).toString().padLeft(width, '0');
  }

  @override
  String toString() =>
      'DailyResult(${seconds}s, $moves moves, $helpers helpers, $submittedAt)';
}
