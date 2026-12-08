import 'package:binario/core/daily_reminder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a day after the solve, to the minute', () {
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 16, 5)),
      DateTime(2026, 12, 8, 16, 5),
    );
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 9)),
      DateTime(2026, 12, 8, 9),
    );
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 21, 59)),
      DateTime(2026, 12, 8, 21, 59),
    );
  });

  test('a night solve is reminded at nine the next morning', () {
    // 22:00-23:59: earlier, at nine on the next day, so that day's puzzle
    // is not skipped.
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 22)),
      DateTime(2026, 12, 8, 9),
    );
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 23, 45)),
      DateTime(2026, 12, 8, 9),
    );
    // 00:00-08:59: nine on the next day.
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 2, 30)),
      DateTime(2026, 12, 8, 9),
    );
    expect(
      DailyReminder.after(DateTime(2026, 12, 7, 8, 59)),
      DateTime(2026, 12, 8, 9),
    );
  });

  test('across a month and a year end', () {
    expect(
      DailyReminder.after(DateTime(2026, 12, 31, 23)),
      DateTime(2027, 1, 1, 9),
    );
    expect(
      DailyReminder.after(DateTime(2026, 11, 30, 12)),
      DateTime(2026, 12, 1, 12),
    );
  });
}
