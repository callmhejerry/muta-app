import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static AndroidNotificationChannel androidNotificationChannel =
      const AndroidNotificationChannel("Main", "Main notifications");

  // Initialize notifications
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings();

    tz.initializeTimeZones();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    final androidNotificationPlugin =
        _notificationsPlugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

    await androidNotificationPlugin?.requestNotificationsPermission();
    await androidNotificationPlugin?.requestExactAlarmsPermission();
    await androidNotificationPlugin?.createNotificationChannel(
      androidNotificationChannel,
    );

    await _notificationsPlugin.initialize(settings);
  }

  static Future<void> showNotification({
    required String title,
    required String body,
    Importance importance = Importance.defaultImportance,
    Priority priority = Priority.defaultPriority,
  }) async {
    NotificationDetails notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        androidNotificationChannel.id,
        androidNotificationChannel.name,
        importance: importance,
        priority: priority,
      ),
    );

    await _notificationsPlugin.show(0, title, body, notificationDetails);
  }

  // Schedule daily notification at a specific time (e.g., 8:00 PM)
  static Future<void> scheduleNotification({
    required int id,
    required DateTime date,
    required String title,
    required String body,
    required String androidNotificationChannelId,
    required String androidNotificationChannelDescription,
    String? payload,
    bool isDaily = false,
  }) async {
    if (DateTime.now().isAfter(date)) return;

    try {
      AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        androidNotificationChannelId,
        androidNotificationChannelDescription,
        importance: Importance.max,
        priority: Priority.high,
      );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

      NotificationDetails platformDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        _nextInstanceOfTime(date),
        platformDetails,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents:
            isDaily
                ? DateTimeComponents.time
                : DateTimeComponents.dateAndTime, // Repeat daily
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // Calculate the next occurrence of the desired time
  static tz.TZDateTime _nextInstanceOfTime(DateTime date) {
    tz.TZDateTime scheduledDate = tz.TZDateTime.from(date, tz.local);
    return scheduledDate;
  }
}
