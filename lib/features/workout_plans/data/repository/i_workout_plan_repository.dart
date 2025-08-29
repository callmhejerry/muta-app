import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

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

  Future<WorkoutPlanEntity> getWorkoutPlanDetails(String workoutPlanId);

  Future<List<WorkoutPlanEntity>> getActiveWorkoutPlans({
    required int page,
    required int limit,
  });

  Future<List<WorkoutPlanEntity>> getWorkoutPlansByName({
    required String name,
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

  Future<List<WorkoutCategoryEntity>> getWorkoutCategories();
}
