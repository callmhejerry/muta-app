import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';

import '../model/weight_trend_response_model.dart';

abstract interface class IAnalysisrepository {
  Future<bool> logSleepHours({required int sleepHours});
  Future<bool> logWaterInTake({required num waterQuantityInLitres});
  Future<bool> logHeightAndWeight({
    required num? weightInKg,
    required num? heightInFeet,
  });
  Future<bool> updateWeight({required num weightInKg});
  Future<int> getCompletedDietPlans();
  Future<int> getCompletedWorkoutPlans();
  Future<int?> getWaterInTake();
  Future<double?> getBmi();
  Future<double?> getCurrentWeight();
  Future<double?> getWeightLoss();
  Future<List<SleepLogEntity>> getSleepData();

  Future<List<String>> getWeightImprovementTips();
  Future<WeightTrendResponse> getWeightTrend({WeightRange range = .oneMonth});
}
