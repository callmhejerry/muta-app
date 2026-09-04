import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/data/datasource/analysis_datasource.dart';
import 'package:muta_app/user_app/features/analysis/data/model/weight_trend_response_model.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/user_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_datasource.dart';

import 'package:muta_app/user_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';

class AnalysisRepository implements IAnalysisrepository {
  final AnalysisDatasource analysisDatasource;
  final WorkoutPlanDatasource workoutPlanDatasource;
  final DietRemoteDatasource dietRemoteDatasource;
  final UserDatasource userDatasource;

  AnalysisRepository({
    required this.userDatasource,
    required this.analysisDatasource,
    required this.dietRemoteDatasource,
    required this.workoutPlanDatasource,
  });

  @override
  Future<double?> getBmi({String? userId}) async {
    final weightTrend = await analysisDatasource.getWeightTrend(userId: userId);

    return weightTrend.currentWeight;
  }

  @override
  Future<int> getCompletedDietPlans({String? userId}) async {
    final completedDietPlans = await dietRemoteDatasource.getCompletedDiets(
      userId: userId,
    );
    return completedDietPlans.length;
  }

  @override
  Future<int> getCompletedWorkoutPlans({String? userId}) async {
    final completedWorkoutPlans = await workoutPlanDatasource
        .getCompletedWorkoutPlans(userId: userId);
    return completedWorkoutPlans.length;
  }

  @override
  Future<double?> getCurrentWeight({String? userId}) async {
    final weightTrend = await analysisDatasource.getWeightTrend(userId: userId);

    return weightTrend.currentWeight;
  }

  @override
  Future<int?> getWaterInTake({String? userId}) async {
    final response = await analysisDatasource.getWaterIntakeLog(userId: userId);

    return response?.litres.toInt();
  }

  @override
  Future<List<String>> getWeightImprovementTips() async {
    try {
      return analysisDatasource.getWeightImprovementTips();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<double?> getWeightLoss({String? userId}) async {
    return analysisDatasource.getWeightLoss(userId: userId);
  }

  @override
  Future<bool> logHeightAndWeight({
    required num? weightInKg,
    required num? heightInFeet,
  }) async {
    await Future.wait([
      if (heightInFeet != null) userDatasource.logHeight(height: heightInFeet),
      if (weightInKg != null) userDatasource.logWeight(weight: weightInKg),
    ]);

    return true;
  }

  @override
  Future<bool> logSleepHours({required int sleepHours}) async {
    await analysisDatasource.logSleep(sleepHours: sleepHours);
    return true;
  }

  @override
  Future<bool> logWaterInTake({required num waterQuantityInLitres}) async {
    await analysisDatasource.logWaterIntake(waterIntake: waterQuantityInLitres);

    return true;
  }

  @override
  Future<bool> updateWeight({required num weightInKg}) async {
    await userDatasource.logWeight(weight: weightInKg);
    return true;
  }

  @override
  Future<List<SleepLogEntity>> getSleepData({String? userId}) async {
    final result = await analysisDatasource.getSleepLogs(userId: userId);
    return result.map((e) {
      return SleepLogEntity(
        hours: e.hours.toInt(),
        date: DateTime.parse(e.date).toLocal(),
      );
    }).toList();
  }

  @override
  Future<WeightTrendResponse> getWeightTrend({
    WeightRange range = .oneMonth,
    String? userId,
  }) async {
    return await analysisDatasource.getWeightTrend(
      range: range.toStringValue(),
      userId: userId,
    );
  }
}
