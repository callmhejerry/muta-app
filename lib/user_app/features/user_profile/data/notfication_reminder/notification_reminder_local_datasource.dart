import 'dart:convert';

import 'package:muta_app/user_app/features/user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationReminderLocalDatasource {
  SharedPreferencesAsync sharedPref = SharedPreferencesAsync();
  static const _waterReminderKey = "water_reminder_key";
  static const _sleepReminderKey = "sleep_reminder_key";
  static const _pushNotificationKey = "push_notification_key";
  static const _soundNotificationKey = "sound_notification_key";
  static const _setInitialNotificationSetting = "initial_setting";

  Future<bool> hasSetInitialNotificationSetting() async {
    final result = await sharedPref.getBool(_setInitialNotificationSetting);
    return result ?? false;
  }

  Future<void> setInitialSetting({
    required SleepReminderNotificationEntity sleepReminder,
    required WaterReminderNotificationEntity waterReminder,
    required bool pushNotificationSetting,
    required bool soundNotificationSetting,
  }) async {
    await saveSleepReminder(sleepReminder: sleepReminder);
    await saveWaterReminder(waterReminder: waterReminder);
    await savePushNotificationSetting(pushNotificationSetting);
    await saveSoundNotifcationSetting(soundNotificationSetting);
    await sharedPref.setBool(_setInitialNotificationSetting, true);
  }

  Future<void> saveWaterReminder({
    required WaterReminderNotificationEntity waterReminder,
  }) async {
    final reminderJson = jsonEncode(waterReminder.toJson());
    await sharedPref.setString(_waterReminderKey, reminderJson);
  }

  Future<WaterReminderNotificationEntity?> getWaterReminder() async {
    final reminderJson = await sharedPref.getString(_waterReminderKey);
    if (reminderJson == null) return null;

    return WaterReminderNotificationEntity.fromJson(jsonDecode(reminderJson));
  }

  Future<void> saveSleepReminder({
    required SleepReminderNotificationEntity sleepReminder,
  }) async {
    final reminderJson = jsonEncode(sleepReminder.toJson());
    await sharedPref.setString(_sleepReminderKey, reminderJson);
  }

  Future<SleepReminderNotificationEntity?> getSleepReminder() async {
    final reminderJson = await sharedPref.getString(_sleepReminderKey);
    if (reminderJson == null) return null;

    return SleepReminderNotificationEntity.fromJson(jsonDecode(reminderJson));
  }

  Future<bool> getSoundNotificationSetting() async {
    final soundSetting = await sharedPref.getBool(_soundNotificationKey);
    return soundSetting ?? true;
  }

  Future<bool> getPushNotificationSetting() async {
    final pushNotificationSetting = await sharedPref.getBool(
      _pushNotificationKey,
    );
    return pushNotificationSetting ?? true;
  }

  Future<void> saveSoundNotifcationSetting(bool value) async {
    await sharedPref.setBool(_soundNotificationKey, value);
  }

  Future<void> savePushNotificationSetting(bool value) async {
    await sharedPref.setBool(_pushNotificationKey, value);
  }
}
