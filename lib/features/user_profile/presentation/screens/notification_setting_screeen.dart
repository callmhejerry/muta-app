import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/timeof_day_extension.dart';
import 'package:muta_app/core/utils/show_time_picker.dart';
import 'package:muta_app/features/user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc.dart';

import '../../bloc/notification_reminder_bloc/notification_reminder_bloc_state.dart';

class NotificationSettingScreeen extends StatelessWidget {
  static const name = 'notfication-setting-screen';
  static const path = "notfication-setting";
  static const coachName = "coach-notification-setting-screen";
  static const coachPath = "coach/notification-setting";

  const NotificationSettingScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification & Reminders")),
      body:
          BlocBuilder<NotificationReminderBloc, NotificationReminderBlocState>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffEDEDED)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      NotificationSettingTile(
                        onTap: null,
                        subTitle: Text(
                          "Turn on/off all push notifications",
                          style: AppText.smallText.copyWith(
                            color: Color(0xff737373),
                          ),
                        ),
                        title: Text(
                          "Allow Push Notifications",
                          style: AppText.bodyBase.copyWith(),
                        ),
                        isNotificationOn: state.allowPushNotification,
                        toggleNotification: (value) => context
                            .read<NotificationReminderBloc>()
                            .toggleAllowPushNotification(value: value),
                      ),
                      Divider(height: 0, color: Color(0xffEDEDED)),
                      NotificationSettingTile(
                        onTap: null,
                        subTitle: FittedBox(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Receive audible alerts and vibrations",
                            style: AppText.smallText.copyWith(
                              color: Color(0xff737373),
                            ),
                          ),
                        ),
                        title: Text(
                          "Sound & Vibration",
                          style: AppText.bodyBase.copyWith(),
                        ),
                        isNotificationOn: state.allowSoundAndVibration,
                        toggleNotification: (value) {
                          context
                              .read<NotificationReminderBloc>()
                              .toggleSoundAndVibration(value: value);
                        },
                      ),
                      Divider(height: 0, color: Color(0xffEDEDED)),
                      ListenableBuilder(
                        listenable: state.waterReminderNotification,
                        builder: (context, child) {
                          return NotificationSettingTile(
                            onTap: null,
                            subTitle: SizedBox(
                              height: 30,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final time = state
                                      .waterReminderNotification
                                      .allowedTimes[index];
                                  return NotificationSettingTimeWidget(
                                    time: time.formatTimeOfDay(context),
                                    onTap: () async {
                                      final selectedTime =
                                          await showAdaptiveTimePicker(
                                            context: context,
                                            initialTime: time,
                                          );
                                      if (selectedTime == null) return;
                                      if (context.mounted) {
                                        context
                                            .read<NotificationReminderBloc>()
                                            .setWaterInTakeReminderTime(
                                              index: index,
                                              time: selectedTime,
                                            );
                                      }
                                    },
                                  );
                                },
                                separatorBuilder: (context, index) => Gap(4),
                                itemCount: state
                                    .waterReminderNotification
                                    .allowedTimes
                                    .length,
                              ),
                            ),
                            title: Text(
                              "Water in-take reminder",
                              style: AppText.bodyBase.copyWith(),
                            ),
                            isNotificationOn: state
                                .waterReminderNotification
                                .allowNotification,
                            toggleNotification: (value) {
                              context
                                  .read<NotificationReminderBloc>()
                                  .toggleWaterReminder(value: value);
                            },
                          );
                        },
                      ),
                      Divider(height: 0, color: Color(0xffEDEDED)),
                      ListenableBuilder(
                        listenable: state.sleepReminderNotificationEntity,
                        builder: (context, child) {
                          return NotificationSettingTile(
                            onTap: null,
                            subTitle: SizedBox(
                              height: 30,
                              child: NotificationSettingTimeWidget(
                                time: state
                                    .sleepReminderNotificationEntity
                                    .allowedTime
                                    .formatTimeOfDay(context),
                                onTap: () async {
                                  final selectedTime =
                                      await showAdaptiveTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now(),
                                      );
                                  if (selectedTime == null) return;
                                  if (context.mounted) {
                                    context
                                        .read<NotificationReminderBloc>()
                                        .setSleepReminderTime(selectedTime);
                                  }
                                },
                              ),
                            ),
                            title: Text(
                              "Update sleep log reminder",
                              style: AppText.bodyBase.copyWith(),
                            ),
                            isNotificationOn: state
                                .sleepReminderNotificationEntity
                                .allowNotification,
                            toggleNotification: (value) {
                              context
                                  .read<NotificationReminderBloc>()
                                  .toggleSleepReminder(value: value);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}

class NotificationSettingTimeWidget extends StatelessWidget {
  final String time;
  final VoidCallback? onTap;
  const NotificationSettingTimeWidget({
    super.key,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        height: 30,
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffEDEDED)),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: 2,
          children: [
            Icon(Icons.notifications_active_outlined, size: 16),
            Text(time, style: AppText.tinyText),
          ],
        ),
      ),
    );
  }
}

class NotificationSettingTile extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget title;
  final Widget subTitle;
  final bool isNotificationOn;
  final Function(bool) toggleNotification;

  const NotificationSettingTile({
    super.key,
    required this.onTap,
    required this.title,
    required this.subTitle,
    required this.isNotificationOn,
    required this.toggleNotification,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsetsGeometry.all(24),
        child: Row(
          spacing: 20,
          children: [
            Expanded(
              child: Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(alignment: Alignment.centerLeft, child: title),
                  subTitle,
                ],
              ),
            ),
            Switch.adaptive(
              activeTrackColor: AppColors.primaryColor,
              value: isNotificationOn,
              onChanged: toggleNotification,
            ),
          ],
        ),
      ),
    );
  }
}
