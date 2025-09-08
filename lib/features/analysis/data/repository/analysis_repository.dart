import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/analysis/data/datasource/analysis_datasource.dart';
import 'package:muta_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/model/datasource/user_datasource.dart';

import 'package:muta_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';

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
    final completedWorkoutPlans =
        await workoutPlanDatasource.getCompletedWorkoutPlans();
    return completedWorkoutPlans.length;
  }

  @override
  Future<double> getCurrentWeight() async {
    final user = await userDatasource.getUserAccount();
    final userEntity = user.toUserEntity();
    if (userEntity.userType == UserType.coach) {
      throw UnknownException('Coach cannot have bmi');
    }

    final userProfile = userEntity.profileEntity as UserProfileEntity;

    final userWeight = userProfile.weight?['value'];
    if (userWeight == null) {
      throw UnknownException("Invalid user weight ($userWeight)");
    }

    return double.parse(userWeight);
  }

  @override
  Future<int?> getWaterInTake() async {
    final response = await analysisDatasource.getWaterIntakeLog();

    return response?.litres.toInt();
  }

  @override
  Future<List<String>> getWeightImprovementTips() async {
    // TODO: implement getWeightImprovementTips
    return [
      'Eat more whole, minimally processed foods like fruits, vegetables, lean proteins, and whole grains. They’re more filling and nutrient-dense.',
      'Even healthy foods can contribute to weight gain if portions are too large. Use your hand or a food scale as a guide.',
      'Drinking enough water supports metabolism and helps control hunger. Aim for 2–3L daily depending on your activity level.',
    ];
  }

  @override
  Future<double> getWeightLoss() async {
    // TODO: implement getWeightLoss
    return 5;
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
        date: DateTime.parse(e.date),
      );
    }).toList();
  }
}
