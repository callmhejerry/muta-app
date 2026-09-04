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
  Future<int> getCompletedDietPlans({String? userId});
  Future<int> getCompletedWorkoutPlans({String? userId});
  Future<int?> getWaterInTake({String? userId});
  Future<double?> getBmi({String? userId});
  Future<double?> getCurrentWeight({String? userId});
  Future<double?> getWeightLoss({String? userId});
  Future<List<SleepLogEntity>> getSleepData({String? userId});

  Future<List<String>> getWeightImprovementTips();
  Future<WeightTrendResponse> getWeightTrend({
    WeightRange range = .oneMonth,
    String? userId,
  });
}
