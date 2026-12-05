import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

import '../../../coach_app/home/presentation/routes/coach_home_routes.dart';
import '../../../core/utils/app_logger.dart';
import '../../../coach_app/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import '../../../user_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import '../../calls/presentation/routes/user_call_route.dart';

enum NotificationType { call, general, reminder, chat, forum, scheduledCall }

class NotificationService {
  static const int waterReminder1Id = 101;
  static const int waterReminder2Id = 102;
  static const int waterReminder3Id = 103;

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
    final currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone.identifier));

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    final androidNotificationPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    // #8: the notification permission is no longer requested here. It used
    // to be requested both here and by Firebase Messaging, so a user who
    // tapped "Don't allow" was immediately asked again. The single request
    // now lives in PushNotificationService.ensureNotificationPermission().
    await androidNotificationPlugin?.requestExactAlarmsPermission();
    await androidNotificationPlugin?.createNotificationChannel(
      androidNotificationChannel,
    );

    await _notificationsPlugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (details) {
        if (details.payload == null) return;
        handleOnReceiveNotification(details.payload!);
      },
    );
  }

  static void onAppOpen() async {
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await _notificationsPlugin.getNotificationAppLaunchDetails();
    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      final payload =
          notificationAppLaunchDetails!.notificationResponse?.payload;
      if (payload == null) return;
      handleOnReceiveNotification(payload);
    }
  }

  static void handleOnReceiveNotification(String payload) {
    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      final notificationType = NotificationType.values.byName(
        json['notificationType'],
      );

      switch (notificationType) {
        case NotificationType.reminder:
          navigateBasedOnNotification();
          break;
        case .scheduledCall:
        case NotificationType.chat:
        default:
          break;
      }
    } catch (e, s) {
      AppLogger.e("Failed to handle on receive notification", e, s);
    }
  }

  static void navigateToCallScreen() {
    final context = AppRouter.rootNavigatorKey.currentContext;
    if (context == null) return;
    if (AppConfig.userType == .user) {
      (AppConfig.userType == UserType.user
          ? const UserCallHistoryRoute().push(context)
          : const CoachCallHistoryRoute().push(context));
    } else {
      context.read<CoachNavigationBloc>().onTap(context: context, index: 2);
    }
  }

  static void navigateBasedOnNotification() {
    if (AppConfig.userType == UserType.user) {
      final context = AppRouter.rootNavigatorKey.currentContext;
      if (context == null) return;
      context.read<UserBottomNavigationBloc>().onTap(
        context: context,
        index: 4,
      );
    }
  }

  static Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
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
      iOS: DarwinNotificationDetails(presentBadge: false),
    );

    await _notificationsPlugin.show(
      id: title.hashCode,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payload,
    );
  }

  static NotificationDetails _reminderNotificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      'muta_fit_channel', // Channel ID
      'MutaFit Reminders', // Channel Name
      channelDescription: 'Reminders for water, sleep, and workouts.',
      importance: Importance.high,
    );
    // You can customize iOS details here
    const iosDetails = DarwinNotificationDetails();

    return const NotificationDetails(android: androidDetails, iOS: iosDetails);
  }

  static Future<void> scheduleWaterReminders({
    required bool isReminderEnabled,
    required List<TimeOfDay> reminderTimes,
  }) async {
    _notificationsPlugin.cancel(id: waterReminder1Id);
    _notificationsPlugin.cancel(id: waterReminder2Id);
    _notificationsPlugin.cancel(id: waterReminder3Id);

    if (!isReminderEnabled) {
      return;
    }

    for (int i = 0; i < reminderTimes.length; i++) {
      final reminderTime = reminderTimes[i];
      final int reminderId = waterReminder1Id + i;

      final now = tz.TZDateTime.now(tz.local);
      var scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        reminderTime.hour,
        reminderTime.minute,
        0,
      );

      if (scheduledDate.isBefore(now)) {
        scheduledDate.add(Duration(days: 1));
      }

      await _notificationsPlugin.zonedSchedule(
        id: reminderId,
        title: "💦 Water Reminder",
        body:
            "You’re one step closer to your 8L goal. Every sip counts towards a fitter you. Log it in!",
        scheduledDate: scheduledDate,
        notificationDetails: _reminderNotificationDetails(),
        androidScheduleMode: .exact,
        matchDateTimeComponents: .time,
        payload: jsonEncode({
          'notificationType': "reminder",
          'reminderType': "water_reminder",
        }),
      );
    }
  }

  static Future<void> scheduleSleepReminder({
    required int hour,
    required int minute,
    required bool isReminderEnabled,
  }) async {
    const int sleepReminderId = 201;
    await _notificationsPlugin.cancel(id: sleepReminderId);

    if (!isReminderEnabled) return;

    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
      0,
      0,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(Duration(days: 1));
    }

    await _notificationsPlugin.zonedSchedule(
      id: sleepReminderId,
      title: "😴 How was your sleep",
      body: "Log your sleep hours for better analysis",
      scheduledDate: scheduledDate,
      notificationDetails: _reminderNotificationDetails(),
      androidScheduleMode: .exact,
      matchDateTimeComponents: .time,
      payload: jsonEncode({
        'notificationType': "reminder",
        'reminderType': "sleep_reminder",
      }),
    );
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
        id: id,
        title: title,
        body: body,
        scheduledDate: _nextInstanceOfTime(date),
        notificationDetails: platformDetails,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: isDaily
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
