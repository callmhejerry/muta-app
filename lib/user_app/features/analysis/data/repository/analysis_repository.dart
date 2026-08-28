import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/data/datasource/analysis_datasource.dart';
import 'package:muta_app/user_app/features/analysis/data/model/weight_trend_response_model.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/user_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_datasource.dart';

import 'package:muta_app/user_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';

class AnalysisRepository implements IAnalysisrepository {
  final AnalysisDatasource analysisDatasource;
  final WorkoutPlanDatasource workoutPlanDatasource;
  final DietRemoteDatasource dietRemoteDatasource;
  final UserDatasource userDatasource;

  AnalysisRepository({
    required this.analysisDatasource,
    required this.dietRemoteDatasource,
    required this.workoutPlanDatasource,
    required this.userDatasource,
  });

  @override
  Future<double?> getBmi() async {
    final user = await userDatasource.getUserAccount();
    final userEntity = user.toUserEntity();
    if (userEntity.userType == UserType.coach) {
      throw UnknownException('Coach cannot have bmi');
    }

    final userProfile = userEntity.profileEntity as UserProfileEntity;

    final userBmi = userProfile.bmi();

    if (userBmi == null) return null;
    return double.parse(userBmi);
  }

  @override
  Future<int> getCompletedDietPlans() async {
    final completedDietPlans = await dietRemoteDatasource.getCompletedDiets();
    return completedDietPlans.length;
  }

  @override
  Future<int> getCompletedWorkoutPlans() async {
    final completedWorkoutPlans = await workoutPlanDatasource
        .getCompletedWorkoutPlans();
    return completedWorkoutPlans.length;
  }

  @override
  Future<double?> getCurrentWeight() async {
    final user = await userDatasource.getUserAccount();
    final userEntity = user.toUserEntity();
    if (userEntity.userType == UserType.coach) {
      throw UnknownException('Coach cannot have bmi');
    }

    final userProfile = userEntity.profileEntity as UserProfileEntity;

    final userWeight = userProfile.weight?['value'];
    if (userWeight == null) {
      return null;
    }

    return double.parse(userWeight.toString());
  }

  @override
  Future<int?> getWaterInTake() async {
    final response = await analysisDatasource.getWaterIntakeLog();

    return response?.litres.toInt();
  }

  @override
  Future<List<String>> getWeightImprovementTips() async {
    return analysisDatasource.getWeightImprovementTips();
  }

  @override
  Future<double?> getWeightLoss() async {
    return analysisDatasource.getWeightLoss();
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
  Future<List<SleepLogEntity>> getSleepData() async {
    final result = await analysisDatasource.getSleepLogs();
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
  }) async {
    return await analysisDatasource.getWeightTrend(
      range: range.toStringValue(),
    );
  }
}
