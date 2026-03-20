import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/is_today.dart';
import 'package:muta_app/features/calls/domain/entity/scheduled_call_entity.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_button.dart';
import '../../bloc/call_bloc/call_bloc.dart';

class ScheduleCallWidget extends StatelessWidget {
  final ScheduledCallEntity scheduledCallEntity;
  const ScheduleCallWidget({super.key, required this.scheduledCallEntity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      padding: .symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: .circular(7),
        color: Color(0xffF5FAFF),
        border: Border.all(color: AppColors.primaryColor30),
      ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: .start,
            spacing: 14,
            children: [
              CircleAvatar(
                backgroundImage:
                    scheduledCallEntity.call.callInitiator.imageUrl != null
                    ? Image.network(
                        scheduledCallEntity.call.callInitiator.imageUrl!,
                      ).image
                    : null,
              ),
              Expanded(
                child: Column(
                  spacing: 2,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      switch (AppConfig.userType) {
                        .coach => "Scheduled call",
                        .user => "Invitation to Call",
                      },
                      style: AppText.bodyBase.copyWith(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),

                    switch (AppConfig.userType) {
                      .coach => Text(
                        '${isToday(scheduledCallEntity.callDate) ? "Today" : DateFormat('dd, MMM, yyyy').format(scheduledCallEntity.callDate)}, ${scheduledCallEntity.startTime} - ${scheduledCallEntity.endTime}, you have a call with ${scheduledCallEntity.call.callInitiator.userName}',
                      ),
                      .user => Text(
                        '${isToday(scheduledCallEntity.callDate) ? "Today" : DateFormat('dd, MMM, yyyy').format(scheduledCallEntity.callDate)}, ${scheduledCallEntity.startTime} - ${scheduledCallEntity.endTime}, Coach ${scheduledCallEntity.call.callInitiator.userName}',
                        style: AppText.tinyText.copyWith(height: 1.6),
                      ),
                    },

                    Text(switch (scheduledCallEntity.call.callType) {
                      .unknown => "unknown",
                      .audio => 'Audio call',
                      .video => 'Video call',
                    }, style: AppText.tinyText.copyWith(height: 1.6)),
                  ],
                ),
              ),
            ],
          ),
          if (isToday(scheduledCallEntity.callDate))
            AppSecondaryButton(
              onTap: () {
                final callBloc = context.read<CallBloc>();
                callBloc.joinCall(call: scheduledCallEntity.call);
              },
              height: 35,
              color: AppColors.primaryColor,
              child: Text(
                "Join",
                style: AppText.smallText.copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: .bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
