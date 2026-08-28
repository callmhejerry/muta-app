import 'package:muta_app/user_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

abstract interface class IWorkoutPlanRepository {
  Future<List<WorkoutPlanEntity>> getAllWorkoutPlans({
    required int page,
    required int limit,
  });

  Future<List<WorkoutPlanEntity>> getRecommendedWorkoutPlans({
    required int page,
    required int limit,
  });

  Future<List<WorkoutPlanEntity>> getWorkoutPlansByCategory({
    required String categoryId,
    required int page,
    required int limit,
  });

  Future<List<ActiveWorkoutPlanEntity>> getActiveWorkoutPlans({
    required int page,
    required int limit,
  });

  Future<List<WorkoutPlanEntity>> getPopularWorkoutPlans({
    required int page,
    required int limit,
  });
  Future<List<WorkoutPlanEntity>> getCompletedWorkoutPlans({
    required int page,
    required int limit,
  });

  Future<dynamic> markWorkoutPlanDayAsCompleted({
    required String workoutPlanId,
    required String dailyWorkoutPlanId,
  });

  Future<List<WorkoutPlanEntity>> searchWorkoutPlanByName({
    required String name,
    required int page,
    required int limit,
  });

  Future<List<WorkoutCategoryEntity>> getWorkoutPlanCategories();

  Future<ActiveWorkoutPlanEntity> getWorkoutPlanProgress({
    required String workoutPlanId,
  });
  Future<ActiveWorkoutPlanEntity> startWorkoutPlan({
    required String workoutPlanId,
  });
  Future<dynamic> resetWorkoutPlan({required String workoutPlanId});

  Future<dynamic> rateWorkoutPlan({
    required String workoutPlanId,
    required double rating,
    String? review,
  });

  Future<List<WorkoutPlanEntity>> getCoachRecommendedWorkoutplan({
    required String coachId,
  });

  Future<dynamic> recommendWorkoutPlanForUser({
    required String userId,
    required String workoutPlanId,
  });
}
