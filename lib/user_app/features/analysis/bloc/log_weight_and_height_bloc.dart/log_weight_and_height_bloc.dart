import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/analysis/bloc/log_weight_and_height_bloc.dart/log_weight_and_height_state.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

class LogWeightAndHeightBloc extends Cubit<LogWeightAndHeightState> {
  final IAnalysisrepository analysisRepository;
  final IUserRepository userRepository;

  LogWeightAndHeightBloc({
    required this.analysisRepository,
    required this.userRepository,
  }) : super(LogWeightAndHeightState());

  Future<void> logWeightAndHeight({
    double? weight,
    double? height,
    VoidCallback? onSuccess,
  }) async {
    try {
      emit(state.copyWith(status: StateStatus.loading));
      await analysisRepository.logHeightAndWeight(
        heightInFeet: height,
        weightInKg: weight,
      );

      unawaited(userRepository.getAccount(forceRefresh: true));

      emit(
        state.copyWith(
          status: StateStatus.success,
          isWeightLogged: weight != null ? true : state.isWeightLogged,
          isHeightLogged: height != null ? true : state.isHeightLogged,
        ),
      );
      if (onSuccess != null) {
        showSuccessMessage("Height and Weight updated successfully");
        onSuccess();
      }
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(status: StateStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
