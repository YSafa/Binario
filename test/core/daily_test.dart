import 'package:binario/core/daily.dart';
import 'package:binario/core/seeded_random.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final dec5 = DailyDay(2026, 12, 5);

  group('DailyDay', () {
    test('the day is the UTC date, whatever the local time zone', () {
      // 02:30 in Turkey (UTC+3) on Dec 6 is still Dec 5 in UTC.
      final turkey = DateTime.parse('2026-12-06T02:30:00+03:00');
      expect(DailyDay.of(turkey), dec5);
      expect(DailyDay.of(DateTime.utc(2026, 12, 5, 23, 59, 59)), dec5);
      expect(DailyDay.of(DateTime.utc(2026, 12, 6)), dec5.next);
    });

    test('key is zero padded and parses back', () {
      expect(DailyDay(2027, 1, 9).key, '2027-01-09');
      expect(DailyDay.parse('2027-01-09'), DailyDay(2027, 1, 9));
      expect(() => DailyDay.parse('2027-01'), throwsFormatException);
    });

    test('next, previous and daysUntil cross months and years', () {
      expect(DailyDay(2026, 12, 31).next, DailyDay(2027, 1, 1));
      expect(DailyDay(2028, 3, 1).previous, DailyDay(2028, 2, 29));
      expect(dec5.daysUntil(DailyDay(2027, 1, 4)), 30);
      expect(dec5.daysUntil(dec5.previous), -1);
    });

    test('timeLeft counts down to 00:00 UTC', () {
      expect(
        dec5.timeLeft(DateTime.utc(2026, 12, 5, 21, 30)),
        const Duration(hours: 2, minutes: 30),
      );
      expect(dec5.timeLeft(DateTime.utc(2026, 12, 6, 0, 1)), Duration.zero);
    });

    test('results are accepted until 01:00 UTC of the next day', () {
      expect(dec5.acceptsResultAt(DateTime.utc(2026, 12, 6, 0, 59)), isTrue);
      expect(dec5.acceptsResultAt(DateTime.utc(2026, 12, 6, 1)), isFalse);
    });
  });

  group('profile names', () {
    test('letters of any alphabet, digits and single spaces', () {
      for (final ok in [
        'Ada',
        'Yıldız Avcısı 7',
        'Ünal',
        'Наталья',
        'さくら星',
        'नमस्ते',
        '1234567890123456',
      ]) {
        expect(DailyRules.isValidName(ok), isTrue, reason: ok);
      }
    });

    test('too short, too long, symbols or extra spaces are refused', () {
      for (final bad in [
        'Al',
        '12345678901234567',
        'a_b_c',
        'hi!!',
        ' Ada',
        'Ada ',
        'Ada  Lovelace',
        'ab\ncd',
      ]) {
        expect(DailyRules.isValidName(bad), isFalse, reason: bad);
      }
    });
  });

  group('DailyDifficulty', () {
    test('percents add up to 100', () {
      final total = DailyDifficulty.values.fold(0, (s, d) => s + d.percent);
      expect(total, 100);
    });

    test('picks roughly 20/55/25 and is reproducible', () {
      final random = SeededRandom(1);
      final counts = {for (final d in DailyDifficulty.values) d: 0};
      for (var i = 0; i < 10000; i++) {
        final d = DailyDifficulty.pick(random);
        counts[d] = counts[d]! + 1;
      }
      expect(counts[DailyDifficulty.easy], inInclusiveRange(1800, 2200));
      expect(counts[DailyDifficulty.medium], inInclusiveRange(5200, 5800));
      expect(counts[DailyDifficulty.hard], inInclusiveRange(2300, 2700));
      expect(
        DailyDifficulty.pick(SeededRandom(7)),
        DailyDifficulty.pick(SeededRandom(7)),
      );
    });
  });

  group('DailyStreak', () {
    /// Solves each of [days] in order, starting from [from].
    DailyStreak solveAll(Iterable<DailyDay> days, [DailyStreak? from]) {
      var s = from ?? DailyStreak.initial;
      for (final d in days) {
        s = s.solve(d).streak;
      }
      return s;
    }

    Iterable<DailyDay> run(DailyDay first, int length) sync* {
      var d = first;
      for (var i = 0; i < length; i++) {
        yield d;
        d = d.next;
      }
    }

    test('a new player has no streak and one freeze', () {
      expect(DailyStreak.initial.count, 0);
      expect(DailyStreak.initial.freezes, 1);
    });

    test('consecutive days grow the streak', () {
      final s = solveAll(run(dec5, 3));
      expect(s.count, 3);
      expect(s.lastDay, dec5.next.next);
    });

    test('solving the same day twice changes nothing', () {
      final once = DailyStreak.initial.solve(dec5).streak;
      final again = once.solve(dec5);
      expect(again.repeated, isTrue);
      expect(again.streak, once);
    });

    test('every 7th streak day completes a week', () {
      var s = DailyStreak.initial;
      final weeks = <int>[];
      for (final d in run(dec5, 15)) {
        final r = s.solve(d);
        if (r.weekCompleted) weeks.add(r.streak.count);
        s = r.streak;
      }
      expect(weeks, [7, 14]);
    });

    test('a missed day uses a freeze; the frozen day does not count', () {
      final s1 = DailyStreak.initial.solve(dec5).streak;
      // Dec 6 missed, Dec 7 solved.
      final s2 = s1.solve(DailyDay(2026, 12, 7)).streak;
      expect(s2.count, 2);
      expect(s2.freezes, 0);
    });

    test('too many missed days break the streak but keep freezes', () {
      final s1 = solveAll(run(dec5, 4));
      // Two days missed with one freeze.
      final s2 = s1.solve(DailyDay(2026, 12, 11)).streak;
      expect(s2.count, 1);
      expect(s2.freezes, 1);
    });

    test('settle shows the streak as it stands today', () {
      final s = solveAll(run(dec5, 3)); // last day Dec 7, one freeze
      // Today Dec 8 is not missed yet.
      expect(s.settle(DailyDay(2026, 12, 8)), s);
      // Dec 8 missed: the freeze covers it.
      final frozen = s.settle(DailyDay(2026, 12, 9));
      expect(frozen.count, 3);
      expect(frozen.freezes, 0);
      expect(frozen.lastDay, DailyDay(2026, 12, 8));
      // Settling again the same day is a no-op.
      expect(frozen.settle(DailyDay(2026, 12, 9)), frozen);
      // Dec 8 and 9 missed: broken.
      final broken = s.settle(DailyDay(2026, 12, 10));
      expect(broken.count, 0);
      expect(broken.lastDay, isNull);
      expect(broken.freezes, 1);
    });

    test('14 solves earn a freeze, only while below the maximum', () {
      final s = solveAll(run(dec5, 14));
      expect(s.freezes, 2);
      expect(s.solvesTowardFreeze, 0);
      // At the maximum, solves do not count toward the next one.
      final more = solveAll(run(DailyDay(2026, 12, 19), 5), s);
      expect(more.freezes, 2);
      expect(more.solvesTowardFreeze, 0);
    });

    test('solves not in a row still count toward a freeze', () {
      var s = DailyStreak.initial;
      var d = dec5;
      for (var i = 0; i < 13; i++) {
        s = s.solve(d).streak;
        d = d.next.next.next.next; // three days missed each time
      }
      expect(s.solvesTowardFreeze, 13);
      expect(s.freezes, 1);
    });

    test('a freeze can be bought up to the maximum', () {
      final s = DailyStreak.initial.withFreezeAdded();
      expect(s.freezes, 2);
      expect(s.canAddFreeze, isFalse);
      expect(s.withFreezeAdded, throwsStateError);
    });

    test('survives a JSON round trip', () {
      final s = solveAll(run(dec5, 5));
      expect(DailyStreak.fromJson(s.toJson()), s);
      expect(DailyStreak.fromJson(const {}), DailyStreak.initial);
    });
  });

  group('DailyResult', () {
    final t0 = DateTime.utc(2026, 12, 5, 10);
    DailyResult r(int s, int m, int h, [int later = 0]) => DailyResult(
      seconds: s,
      moves: m,
      helpers: h,
      submittedAt: t0.add(Duration(seconds: later)),
    );

    test('ranks by time, moves, helpers, then who sent first', () {
      final ranked = [
        r(90, 20, 0, 5),
        r(80, 25, 3),
        r(90, 19, 9),
        r(90, 20, 1),
        r(90, 20, 0, 1),
      ]..sort();
      expect(ranked.map((x) => [x.seconds, x.moves, x.helpers]), [
        [80, 25, 3],
        [90, 19, 9],
        [90, 20, 0],
        [90, 20, 0],
        [90, 20, 1],
      ]);
      expect(ranked[2].submittedAt.isBefore(ranked[3].submittedAt), isTrue);
    });

    test('scoreKey then arrival sorts the same way as compareTo', () {
      final results = [
        r(9, 30, 0),
        r(100, 2, 0),
        r(10, 30, 0),
        r(10, 4, 11),
        r(10, 4, 2),
        r(10, 4, 2, 3),
        r(10, 4, 2, 1),
        r(5000000, 1, 0),
      ];
      final byCompare = [...results]..sort();
      final byKey = [...results]
        ..sort((a, b) {
          final c = a.scoreKey.compareTo(b.scoreKey);
          return c != 0 ? c : a.submittedAt.compareTo(b.submittedAt);
        });
      expect(byKey, byCompare);
      expect(DailyResult.scoreKeyOf(412, 31, 2), '000412-0031-002');
    });
  });
}
