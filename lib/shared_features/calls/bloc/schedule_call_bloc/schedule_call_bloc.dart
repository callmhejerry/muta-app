import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/utils/timeof_day_extension.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

import 'schedule_call_bloc_state.dart';

class ScheduleCallBloc extends Cubit<ScheduleCallBlocState> {
  final ICallRepository callRepository;

  ScheduleCallBloc({required this.callRepository})
    : super(
        ScheduleCallBlocState(
          stateStatus: .initial,
          getScheduledCallsStatus: .initial,
          scheduledCalls: [],
        ),
      );

  Future<void> scheduleCall({
    required String userId,
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    required BuildContext context,
    String? description,
  }) async {
    final user = sl.get<IUserRepository>().user;
    if (user == null) return;
    if (state.stateStatus == .loading) return;
    try {
      emit(state.copyWith(stateStatus: .loading));
      await callRepository.scheduleCall(
        callDate: callDate,
        startTime: startTime,
        endTime: endTime,
        callType: callType,
        coachId: user.id,
        userId: userId,
        description: description,
      );
      if (context.mounted) {
        NotificationService.scheduleNotification(
          androidNotificationChannelDescription:
              Constants.dietPlanAndroidNotificationChannelDescription,
          androidNotificationChannelId:
              Constants.dietPlanAndroidNotificationChannelId,
          body:
              'Your scheduled call begins in 5 minutes at ${startTime.formatTimeOfDay(context)}. Tap to join.',
          date: callDate.copyWith(
            hour: startTime.hour,
            minute: startTime.minute,
          ),
          id: DateTime.now().millisecondsSinceEpoch % 1000,
          title: '📞 Upcoming Call in 5 Minutes',
          isDaily: false,
        );
      }

      emit(state.copyWith(stateStatus: .success));
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(state.copyWith(stateStatus: .error));
    }
  }

  Future<void> getScheduledCalls() async {
    if (state.getScheduledCallsStatus == .loading) return;
    try {
      emit(state.copyWith(getScheduledCallsStatus: .loading));
      final scheduledCalls = await callRepository.getAllScheduledCalls();
      emit(
        state.copyWith(
          getScheduledCallsStatus: .success,
          scheduledCalls: scheduledCalls,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.toString(),
          getScheduledCallsStatus: .error,
        ),
      );
    }
  }
}
