import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';

class AnalysisScreenBlocState {
  final StateStatus stateStatus;
  final Loadable<BMIData?> bmiData;
  final Loadable<List<SleepLogEntity>> sleepData;
  final Loadable<CompletedPlans?> completedPlans;
  final Loadable<int?> waterIntake;

  AnalysisScreenBlocState({
    this.stateStatus = StateStatus.initial,
    this.bmiData = const Loadable(),
    this.sleepData = const Loadable(),
    this.completedPlans = const Loadable(),
    this.waterIntake = const Loadable<int?>(),
  });

  AnalysisScreenBlocState copyWith({
    StateStatus? stateStatus,
    Loadable<BMIData?>? bmiData,
    Loadable<List<SleepLogEntity>>? sleepData,
    Loadable<CompletedPlans?>? completedPlans,
    Loadable<int?>? waterIntake,
  }) {
    return AnalysisScreenBlocState(
      stateStatus: stateStatus ?? this.stateStatus,
      bmiData: bmiData ?? this.bmiData,
      sleepData: sleepData ?? this.sleepData,
      completedPlans: completedPlans ?? this.completedPlans,
      waterIntake: waterIntake ?? this.waterIntake,
    );
  }
}

class BMIData {
  final num? curentBMI;
  final num? currentWeight;
  final num? weightGoalLoss;
  final List<String> weightImprovementTips;

  BMIData({
    required this.curentBMI,
    required this.currentWeight,
    required this.weightGoalLoss,
    required this.weightImprovementTips,
  });
}

class CompletedPlans {
  final int dietPlans;
  final int workoutPlans;

  CompletedPlans({required this.dietPlans, required this.workoutPlans});
}
