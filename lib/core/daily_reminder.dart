/// When the daily puzzle reminder goes off: one day after the player solved
/// a daily, moved out of the night so nobody is woken up.
library;

abstract final class DailyReminder {
  /// From this hour (local time) on, the reminder waits for the morning.
  static const quietFrom = 22;

  /// The hour (local time) a reminder that fell in the night is shown.
  static const morning = 9;

  /// The reminder for a daily solved at [solved] (the phone's local time):
  /// 24 hours later; when that falls in the night, at [morning] of the same
  /// date instead. A late-evening time moves earlier, not to the morning
  /// after, so the next day's puzzle is never skipped.
  static DateTime after(DateTime solved) {
    final next = solved.add(const Duration(days: 1));
    if (next.hour >= quietFrom || next.hour < morning) {
      return DateTime(next.year, next.month, next.day, morning);
    }
    return next;
  }
}
