import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_sleep_hours_bloc/log_sleep_hours_bloc_state.dart';

import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';

class LogSleepHoursBloc extends Cubit<LogSleepHoursBlocState> {
  IAnalysisrepository analysisRepository;
  LogSleepHoursBloc({required this.analysisRepository})
    : super(LogSleepHoursBlocState());

  Future<void> logSleepHours({
    required int hours,
    VoidCallback? onSuccess,
  }) async {
    if (hours > 24) {
      showErrorMessage(
        "Sleep hours cannot be more than 24 hours",
        error: '',
        stackTrace: null,
      );
      return;
    }

    try {
      emit(state.copyWith(status: StateStatus.loading));
      await analysisRepository.logSleepHours(sleepHours: hours);
      emit(state.copyWith(status: StateStatus.success, isSuccess: true));
      showSuccessMessage("Sleep hours updated successfully");
      if (onSuccess != null) {
        onSuccess();
      }
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          status: StateStatus.error,
          errorMessage: e.toString(),
          isSuccess: false,
        ),
      );
    }
  }
}
