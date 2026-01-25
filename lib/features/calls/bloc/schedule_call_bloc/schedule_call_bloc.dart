import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

import 'schedule_call_bloc_state.dart';

class ScheduleCallBloc extends Cubit<ScheduleCallBlocState> {
  final ICallRepository callRepository;

  ScheduleCallBloc({required this.callRepository})
    : super(ScheduleCallBlocState(stateStatus: .initial));

  Future<void> scheduleCall({
    required String userId,
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    String? description,
  }) async {
    final user = sl.get<UserRepository>().user;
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
      );
      emit(state.copyWith(stateStatus: .success));
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(state.copyWith(stateStatus: .error));
    }
  }
}
