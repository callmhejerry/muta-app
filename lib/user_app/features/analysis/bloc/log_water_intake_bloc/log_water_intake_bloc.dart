import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_water_intake_bloc/log_water_intake_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';

class LogWaterIntakeBloc extends Cubit<LogWaterIntakeBlocState> {
  IAnalysisrepository analysisRepository;
  LogWaterIntakeBloc({required this.analysisRepository})
    : super(LogWaterIntakeBlocState());

  Future<void> logWaterIntake({
    required int amount,
    VoidCallback? onSuccess,
  }) async {
    try {
      emit(state.copyWith(status: StateStatus.loading));
      await analysisRepository.logWaterInTake(waterQuantityInLitres: amount);
      emit(state.copyWith(status: StateStatus.success, isSuccess: true));
      showSuccessMessage("Water intake logged successfully");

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
