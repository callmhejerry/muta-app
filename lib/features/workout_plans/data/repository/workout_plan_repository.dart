import 'package:muta_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';
import 'package:muta_app/features/workout_plans/data/repository/i_workout_plan_repository.dart';
import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

class WorkoutPlanRepository implements IWorkoutPlanRepository {
  final WorkoutPlanDatasource workoutPlanDatasource;
  WorkoutPlanRepository({required this.workoutPlanDatasource});

  @override
  Future<List<WorkoutPlanEntity>> getActiveWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getActiveWorkoutPlans(
      limit: limit,
      page: page,
    );
    return response.map((r) => r.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<List<WorkoutPlanEntity>> getAllWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getAllWorkoutplans(
      limit: limit,
      page: page,
    );
    return response.map((r) => r.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<List<WorkoutPlanEntity>> getCompletedWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getCompletedWorkoutPlans();
    return response.map((r) => r.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<List<WorkoutPlanEntity>> getPopularWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getPopularWorkoutPlans();
    return response.map((r) => r.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<List<WorkoutPlanEntity>> getRecommendedWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getRecommendedWorkoutPlans();
    return response.map((r) => r.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<List<WorkoutCategoryEntity>> getWorkoutCategories() async {
    // Todo: implement when endpoint is available
    return [];
  }

  @override
  Future<WorkoutPlanEntity> getWorkoutPlanDetails(String workoutPlanId) async {
    final response = await workoutPlanDatasource.getWorkoutPlanAction(
      workoutPlanId: workoutPlanId,
    );

    return response.toWorkoutPlanEntity();
  }

  @override
  Future<List<WorkoutPlanEntity>> getWorkoutPlansByCategory({
    required String categoryId,
    required int page,
    required int limit,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<List<WorkoutPlanEntity>> getWorkoutPlansByName({
    required String name,
    required int page,
    required int limit,
  }) {
    throw UnimplementedError();
  }

  @override
  Future markWorkoutPlanDayAsCompleted({
    required String workoutPlanId,
    required String dailyWorkoutPlanId,
  }) async {
    final response = await workoutPlanDatasource.markWorkoutAsCompleted(
      workoutplanRoundId: dailyWorkoutPlanId,
      workoutPlanId: workoutPlanId,
    );
    return response;
  }

  @override
  Future<List<WorkoutPlanEntity>> searchWorkoutPlanByName({
    required String name,
    required int page,
    required int limit,
  }) {
    throw UnimplementedError();
  }
}
