import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shows the daily puzzle reminder: a notification the phone itself shows at
/// a set time (nothing goes through a server). One reminder at a time; a
/// new one replaces the old.
abstract interface class ReminderService {
  /// Whether this device can show reminders (Android; not Windows).
  bool get available;

  /// Asks the player for permission to show notifications (Android 13+
  /// shows a system dialog; older versions just say yes). Returns whether
  /// notifications are allowed.
  Future<bool> requestPermission();

  /// Shows [title] and [body] at [at] (the phone's local time), replacing
  /// the reminder set before.
  Future<void> schedule(
    DateTime at, {
    required String title,
    required String body,
  });

  /// Removes the reminder set before, if any.
  Future<void> cancel();
}

/// The reminder service used by the app; `main` puts the Android one in.
final reminderServiceProvider = Provider<ReminderService>(
  (ref) => FakeReminderService(available: false),
);

/// A [ReminderService] that only remembers what it was asked, for Windows
/// and tests.
class FakeReminderService implements ReminderService {
  FakeReminderService({this.available = true, this.allowed = true});

  @override
  final bool available;

  /// What [requestPermission] answers.
  bool allowed;

  /// How often permission was asked.
  int permissionRequests = 0;

  /// The reminder set now: when, and its text.
  ({DateTime at, String title, String body})? scheduled;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return allowed;
  }

  @override
  Future<void> schedule(
    DateTime at, {
    required String title,
    required String body,
  }) async => scheduled = (at: at, title: title, body: body);

  @override
  Future<void> cancel() async => scheduled = null;
}
