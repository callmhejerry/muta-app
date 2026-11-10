import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';

class AnalysisScreenBloc extends Cubit<AnalysisScreenBlocState> {
  final IAnalysisrepository analysisrepository;
  AnalysisScreenBloc({required this.analysisrepository})
    : super(AnalysisScreenBlocState());

  Future<void> loadAnalysisData({String? userId}) async {
    if (state.stateStatus == StateStatus.loading) return;

    if (state.bmiData.data == null &&
        state.completedPlans.data == null &&
        state.sleepData.data == null &&
        state.waterIntake.data == null) {
      emit(state.copyWith(stateStatus: StateStatus.loading));
    }

    await Future.wait([
      loadBMIData(userId: userId),
      loadSleepData(userId: userId),
      loadCompletedPlans(userId: userId),
      loadWaterIntake(userId: userId),
    ]);

    if ((state.bmiData.status == StateStatus.error &&
            state.bmiData.data == null) &&
        (state.sleepData.status == StateStatus.error &&
            state.sleepData.data == null) &&
        (state.completedPlans.status == StateStatus.error &&
            state.completedPlans.data == null) &&
        (state.waterIntake.status == StateStatus.error &&
            state.waterIntake.data == null)) {
      emit(state.copyWith(stateStatus: StateStatus.error));
    } else {
      emit(state.copyWith(stateStatus: StateStatus.success));
    }
  }

  Future<void> loadCompletedPlans({String? userId}) async {
    if (state.completedPlans.status == StateStatus.loading) return;
    try {
      final completedDietPlans = await analysisrepository.getCompletedDietPlans(
        userId: userId,
      );
      final completedWorkoutPlans = await analysisrepository
          .getCompletedWorkoutPlans(userId: userId);

      final completedPlans = CompletedPlans(
        dietPlans: completedDietPlans,
        workoutPlans: completedWorkoutPlans,
      );
      emit(
        state.copyWith(
          completedPlans: state.completedPlans.copy(
            data: completedPlans,
            status: StateStatus.success,
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          completedPlans: state.completedPlans.copy(
            status: StateStatus.error,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }

  Future<void> loadSleepData({String? userId}) async {
    if (state.sleepData.status == StateStatus.loading) return;
    try {
      final result = await analysisrepository.getSleepData(userId: userId);
      final sleepData = result;
      emit(
        state.copyWith(
          sleepData: state.sleepData.copy(
            data: sleepData,
            status: StateStatus.success,
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          sleepData: state.sleepData.copy(
            status: StateStatus.error,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }

  Future<void> loadWaterIntake({String? userId}) async {
    if (state.waterIntake.status == StateStatus.loading) return;
    try {
      final result = await analysisrepository.getWaterInTake(userId: userId);
      final waterIntake = result;
      emit(
        state.copyWith(
          waterIntake: state.waterIntake.copy(
            data: waterIntake,
            status: StateStatus.success,
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          waterIntake: state.waterIntake.copy(
            status: StateStatus.error,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }

  Future<void> loadBMIData({String? userId}) async {
    if (state.bmiData.status == StateStatus.loading) return;
    try {
      final result = await analysisrepository.getBmi(userId: userId);
      final weight = await analysisrepository.getCurrentWeight(userId: userId);
      final weightLoss = await analysisrepository.getWeightLoss(userId: userId);
      final weightImprovementTips = await analysisrepository
          .getWeightImprovementTips();

      final BMIData bmiData = BMIData(
        curentBMI: result,
        weightImprovementTips: weightImprovementTips,
        currentWeight: weight,
        weightGoalLoss: weightLoss,
      );
      emit(
        state.copyWith(
          bmiData: state.bmiData.copy(
            data: bmiData,
            status: StateStatus.success,
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          bmiData: state.bmiData.copy(
            status: StateStatus.error,
            errorMessage: e.toString(),
          ),
        ),
      );
    }
  }
}
