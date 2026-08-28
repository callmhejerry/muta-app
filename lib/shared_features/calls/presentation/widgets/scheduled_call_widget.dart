import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/is_today.dart';
import 'package:muta_app/shared_features/calls/domain/entities/scheduled_call_entity.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_button.dart';
import '../../bloc/call_bloc/call_bloc.dart';
import '../../bloc/call_bloc/call_bloc_state.dart';

class ScheduleCallWidget extends StatelessWidget {
  final ScheduledCallEntity scheduledCallEntity;
  const ScheduleCallWidget({super.key, required this.scheduledCallEntity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: const Color(0xffF5FAFF),
        border: Border.all(color: AppColors.primaryColor30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage:
                    scheduledCallEntity.callDetails.callInitiator.imageUrl !=
                        null
                    ? Image.network(
                        scheduledCallEntity.callDetails.callInitiator.imageUrl!,
                      ).image
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      switch (AppConfig.userType) {
                        UserType.coach => "Scheduled call",
                        UserType.user => "Invitation to Call",
                      },
                      style: AppText.bodyBase.copyWith(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 2),

                    switch (AppConfig.userType) {
                      UserType.coach => Text(
                        '${isToday(scheduledCallEntity.callDate) ? "Today" : DateFormat('dd, MMM, yyyy').format(scheduledCallEntity.callDate)}, ${scheduledCallEntity.startTime} - ${scheduledCallEntity.endTime}, you have a call with ${scheduledCallEntity.callDetails.callInitiator.userName}',
                      ),
                      UserType.user => Text(
                        '${isToday(scheduledCallEntity.callDate) ? "Today" : DateFormat('dd, MMM, yyyy').format(scheduledCallEntity.callDate)}, ${scheduledCallEntity.startTime} - ${scheduledCallEntity.endTime}, Coach ${scheduledCallEntity.callDetails.callInitiator.userName}',
                        style: AppText.tinyText.copyWith(height: 1.6),
                      ),
                    },

                    const SizedBox(height: 2),
                    Text(switch (scheduledCallEntity.callDetails.callType) {
                      CallType.audio => 'Audio call',
                      CallType.video => 'Video call',
                      _ => "unknown",
                    }, style: AppText.tinyText.copyWith(height: 1.6)),
                  ],
                ),
              ),
            ],
          ),
          if (isToday(scheduledCallEntity.callDate))
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: AppSecondaryButton(
                onTap: () {
                  final callBloc = context.read<CallBloc>();
                  callBloc.joinCall(call: scheduledCallEntity.callDetails);
                },
                height: 35,
                color: AppColors.primaryColor,
                child: Text(
                  "Join",
                  style: AppText.smallText.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
