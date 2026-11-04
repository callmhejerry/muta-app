import 'package:flutter/material.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/timeof_day_extension.dart';

class NotificationReminderBlocState {
  final bool allowPushNotification;
  final bool allowSoundAndVibration;
  final WaterReminderNotificationEntity waterReminderNotification;
  final SleepReminderNotificationEntity sleepReminderNotificationEntity;

  final StateStatus stateStatus;

  NotificationReminderBlocState({
    required this.allowPushNotification,
    required this.allowSoundAndVibration,
    required this.waterReminderNotification,
    required this.sleepReminderNotificationEntity,
    required this.stateStatus,
  });

  NotificationReminderBlocState copyWith({
    bool? allowPushNotification,
    bool? allowSoundAndVibration,
    WaterReminderNotificationEntity? waterReminderNotification,
    SleepReminderNotificationEntity? sleepReminderNotification,
    StateStatus? stateStatus,
  }) {
    return NotificationReminderBlocState(
      allowPushNotification:
          allowPushNotification ?? this.allowPushNotification,
      allowSoundAndVibration:
          allowSoundAndVibration ?? this.allowSoundAndVibration,
      waterReminderNotification:
          waterReminderNotification ?? this.waterReminderNotification,
      sleepReminderNotificationEntity:
          sleepReminderNotification ?? sleepReminderNotificationEntity,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}

class SleepReminderNotificationEntity with ChangeNotifier {
  bool allowNotification;
  TimeOfDay allowedTime;

  SleepReminderNotificationEntity({
    required this.allowNotification,
    required this.allowedTime,
  });

  factory SleepReminderNotificationEntity.fromJson(Map<String, dynamic> json) {
    return SleepReminderNotificationEntity(
      allowNotification: json['allowNotification'],
      allowedTime: TimeofDayExtension.loadTimeOfDay(json['allowedTime']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'allowNotification': allowNotification,
      'allowedTime': allowedTime.convertToSaveableFormat(),
    };
  }

  SleepReminderNotificationEntity.empty()
    : allowNotification = false,
      allowedTime = TimeOfDay(hour: 9, minute: 0);

  void toggleNotification(bool value) {
    allowNotification = value;
    notifyListeners();
  }

  void changeAllowTime(TimeOfDay timeOfDay) {
    allowedTime = timeOfDay;
    notifyListeners();
  }
}

class WaterReminderNotificationEntity extends ChangeNotifier {
  bool allowNotification;
  List<TimeOfDay> allowedTimes;
  WaterReminderNotificationEntity({
    required this.allowNotification,
    required this.allowedTimes,
  });

  factory WaterReminderNotificationEntity.fromJson(Map<String, dynamic> json) {
    return WaterReminderNotificationEntity(
      allowNotification: json['allowNotification'],
      allowedTimes: (List<int>.from(json['allowedTimes']))
          .map(
            (minutesAfterMidnight) =>
                TimeofDayExtension.loadTimeOfDay(minutesAfterMidnight),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'allowNotification': allowNotification,
      'allowedTimes': allowedTimes
          .map((time) => time.convertToSaveableFormat())
          .toList(),
    };
  }

  void toggleNotification(bool value) {
    allowNotification = value;
    notifyListeners();
  }

  void changeAllowTime(List<TimeOfDay> timeOfDay) {
    allowedTimes = timeOfDay;
    notifyListeners();
  }

  WaterReminderNotificationEntity.empty()
    : allowNotification = false,
      allowedTimes = [
        TimeOfDay(hour: 9, minute: 0),
        TimeOfDay(hour: 15, minute: 0),
        TimeOfDay(hour: 21, minute: 0),
      ];
}
