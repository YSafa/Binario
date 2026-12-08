import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'reminders.dart';

/// The real [ReminderService] on Android: a scheduled local notification
/// (flutter_local_notifications). The time is passed in UTC, so no time
/// zone database is needed. Inexact on purpose: Google Play does not give
/// games the exact-alarm permission, and a few minutes late is fine.
class LocalReminderService implements ReminderService {
  LocalReminderService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  /// The id of the one reminder (a new one replaces it).
  static const _id = 1;

  static const _channel = AndroidNotificationDetails(
    'daily_puzzle',
    'Daily puzzle',
    channelDescription: 'A reminder when a new daily puzzle is ready.',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
    icon: 'ic_notification',
  );

  /// Starts the plugin; call once at start-up.
  Future<void> init() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
      ),
    );
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  @override
  bool get available => true;

  @override
  Future<bool> requestPermission() async {
    try {
      return await _android?.requestNotificationsPermission() ?? false;
    } on Object catch (e) {
      debugPrint('Reminder: permission failed: $e');
      return false;
    }
  }

  @override
  Future<void> schedule(
    DateTime at, {
    required String title,
    required String body,
  }) async {
    try {
      await _plugin.zonedSchedule(
        id: _id,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
        notificationDetails: const NotificationDetails(android: _channel),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } on Object catch (e) {
      // A reminder is a nicety: never let it break the game.
      debugPrint('Reminder: scheduling failed: $e');
    }
  }

  @override
  Future<void> cancel() async {
    try {
      await _plugin.cancel(id: _id);
    } on Object catch (e) {
      debugPrint('Reminder: cancel failed: $e');
    }
  }
}
