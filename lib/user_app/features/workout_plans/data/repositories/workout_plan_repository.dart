import 'package:muta_app/user_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

class WorkoutPlanRepository implements IWorkoutPlanRepository {
  final WorkoutPlanDatasource workoutPlanDatasource;
  WorkoutPlanRepository({required this.workoutPlanDatasource});

  @override
  Future<List<ActiveWorkoutPlanEntity>> getActiveWorkoutPlans({
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getActiveWorkoutPlans(
      limit: limit,
      page: page,
    );
    return response.map((r) => r.toEntity()).toList();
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
  Future<List<WorkoutCategoryEntity>> getWorkoutPlanCategories() async {
    final response = await workoutPlanDatasource.getWorkoutplanCategories();
    return response.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<WorkoutPlanEntity>> getWorkoutPlansByCategory({
    required String categoryId,
    required int page,
    required int limit,
  }) async {
    final response = await workoutPlanDatasource.getWorkoutPlanByCategory(
      categoryId: categoryId,
    );
    return response.map((e) => e.toWorkoutPlanEntity()).toList();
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
  }) async {
    final response = await workoutPlanDatasource.searchWorkoutByName(
      name: name,
    );
    return response.map((e) => e.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<ActiveWorkoutPlanEntity> getWorkoutPlanProgress({
    required String workoutPlanId,
  }) async {
    final response = await workoutPlanDatasource.getWorkoutPlanAction(
      workoutPlanId: workoutPlanId,
    );
    return response.toEntity();
  }

  @override
  Future rateWorkoutPlan({
    required String workoutPlanId,
    required double rating,
    String? review,
  }) async {
    return await workoutPlanDatasource.rateWorkoutPlan(
      workoutplanId: workoutPlanId,
      rating: rating,
      review: review,
    );
  }

  @override
  Future resetWorkoutPlan({required String workoutPlanId}) async {
    return await workoutPlanDatasource.resetWorkoutPlan(
      workoutPlanId: workoutPlanId,
    );
  }

  @override
  Future<ActiveWorkoutPlanEntity> startWorkoutPlan({
    required String workoutPlanId,
  }) async {
    final response = await workoutPlanDatasource.joinWorkoutPlan(
      workoutPlanId: workoutPlanId,
    );
    return response.toEntity();
  }

  @override
  Future<List<WorkoutPlanEntity>> getCoachRecommendedWorkoutplan({
    required String coachId,
  }) async {
    final response = await workoutPlanDatasource.getCoachRecommendedPlan(
      coachId: coachId,
    );
    return response.map((res) => res.toWorkoutPlanEntity()).toList();
  }

  @override
  Future<dynamic> recommendWorkoutPlanForUser({
    required String userId,
    required String workoutPlanId,
  }) async {
    return await workoutPlanDatasource.recommendWorkoutPlanForUser(
      userId: userId,
      workoutPlanId: workoutPlanId,
    );
  }
}
