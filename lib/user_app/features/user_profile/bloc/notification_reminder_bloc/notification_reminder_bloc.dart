import 'package:bloc/bloc.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_endpoint.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';
import 'package:muta_app/user_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';

import '../../../../../core/utils/app_logger.dart';
import 'notification_reminder_bloc_state.dart';

class NotificationReminderBloc extends Cubit<NotificationReminderBlocState> {
  final NotificationReminderLocalDatasource notificationReminderLocalDatasource;

  NotificationReminderBloc({required this.notificationReminderLocalDatasource})
    : super(
        NotificationReminderBlocState(
          allowPushNotification: true,
          stateStatus: StateStatus.initial,
          allowSoundAndVibration: true,
          sleepReminderNotificationEntity:
              SleepReminderNotificationEntity.empty(),
          waterReminderNotification: WaterReminderNotificationEntity.empty(),
        ),
      ) {
    getNotificationSettings();
  }

  Future<void> setInitialNotification() async {
    try {
      final hasSetInitialNotification =
          await notificationReminderLocalDatasource
              .hasSetInitialNotificationSetting();
      if (hasSetInitialNotification) return;

      await notificationReminderLocalDatasource.setInitialSetting(
        sleepReminder: SleepReminderNotificationEntity.empty(),
        waterReminder: WaterReminderNotificationEntity.empty(),
        pushNotificationSetting: true,
        soundNotificationSetting: true,
      );
    } catch (e, s) {
      AppLogger.e('Failed to set initial notification', e, s);
    }
  }

  Future<void> getNotificationSettings() async {
    try {
      final result = await Future.wait([
        notificationReminderLocalDatasource.getWaterReminder(),
        notificationReminderLocalDatasource.getSleepReminder(),
        notificationReminderLocalDatasource.getPushNotificationSetting(),
        notificationReminderLocalDatasource.getSoundNotificationSetting(),
      ]);

      final waterReminderNotification =
          result[0] as WaterReminderNotificationEntity?;
      final sleepReminderNotification =
          result[1] as SleepReminderNotificationEntity?;
      final pushNotificationSetting = result[2] as bool;
      final soundNotificationSetting = result[3] as bool;

      if (isClosed) return;
      emit(
        state.copyWith(
          waterReminderNotification:
              waterReminderNotification ??
              WaterReminderNotificationEntity.empty(),
          sleepReminderNotification:
              sleepReminderNotification ??
              SleepReminderNotificationEntity.empty(),
          allowPushNotification: pushNotificationSetting,
          allowSoundAndVibration: soundNotificationSetting,
        ),
      );
    } catch (e, s) {
      AppLogger.e(e.toString(), e, s);
    }
  }

  void toggleAllowPushNotification({required bool value}) async {
    try {
      emit(state.copyWith(allowPushNotification: value));
      await notificationReminderLocalDatasource.savePushNotificationSetting(
        value,
      );
      // Also tell the server, which stops sending non-call pushes while
      // this is off (the system shows those even when the app is closed).
      try {
        await sl<AppClient>().put(
          path: UserEndpoint.updateUser,
          data: {'pushNotificationsEnabled': value},
        );
      } catch (_) {}
    } catch (e) {
      emit(state.copyWith(allowPushNotification: !value));
    }
  }

  void toggleSoundAndVibration({required bool value}) async {
    try {
      emit(state.copyWith(allowSoundAndVibration: value));
      await notificationReminderLocalDatasource.saveSoundNotifcationSetting(
        value,
      );
    } catch (e) {
      emit(state.copyWith(allowSoundAndVibration: !value));
    }
  }

  void toggleWaterReminder({required bool value}) async {
    final waterReminderNotification = state.waterReminderNotification;
    try {
      waterReminderNotification.toggleNotification(value);
      await NotificationService.scheduleWaterReminders(
        isReminderEnabled: value,
        reminderTimes: waterReminderNotification.allowedTimes,
      );
      await notificationReminderLocalDatasource.saveWaterReminder(
        waterReminder: waterReminderNotification,
      );
    } catch (e) {
      waterReminderNotification.toggleNotification(!value);
    }
  }

  void setWaterInTakeReminderTime({
    required TimeOfDay time,
    required int index,
  }) async {
    final waterReminderNotification = state.waterReminderNotification;
    final previousTime = waterReminderNotification.allowedTimes;
    try {
      final newTime = waterReminderNotification.allowedTimes;
      newTime[index] = time;
      waterReminderNotification.changeAllowTime(newTime);
      await NotificationService.scheduleWaterReminders(
        reminderTimes: newTime,
        isReminderEnabled: waterReminderNotification.allowNotification,
      );
      await notificationReminderLocalDatasource.saveWaterReminder(
        waterReminder: waterReminderNotification,
      );
    } catch (e) {
      waterReminderNotification.changeAllowTime(previousTime);
    }
  }

  void toggleSleepReminder({required bool value}) async {
    final sleepReminderNotification = state.sleepReminderNotificationEntity;
    try {
      final time = sleepReminderNotification.allowedTime;

      sleepReminderNotification.toggleNotification(value);
      await NotificationService.scheduleSleepReminder(
        hour: time.hour,
        minute: time.minute,
        isReminderEnabled: value,
      );
      await notificationReminderLocalDatasource.saveSleepReminder(
        sleepReminder: sleepReminderNotification,
      );
    } catch (e) {
      sleepReminderNotification.toggleNotification(!value);
    }
  }

  void setSleepReminderTime(TimeOfDay time) async {
    final sleepReminderNotification = state.sleepReminderNotificationEntity;
    final previousTime = sleepReminderNotification.allowedTime;
    try {
      sleepReminderNotification.changeAllowTime(time);
      await NotificationService.scheduleSleepReminder(
        hour: time.hour,
        minute: time.minute,
        isReminderEnabled: sleepReminderNotification.allowNotification,
      );
      await notificationReminderLocalDatasource.saveSleepReminder(
        sleepReminder: sleepReminderNotification,
      );
    } catch (e) {
      sleepReminderNotification.changeAllowTime(previousTime);
    }
  }
}
