import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

class ActiveWorkoutPlanEntity {
  final WorkoutPlanEntity workoutPlanEntity;
  final int currentDay;
  final String status;
  final List<DailyWorkoutPlanEntity> progress;
  final int daysCompleted;

  const ActiveWorkoutPlanEntity({
    required this.currentDay,
    required this.workoutPlanEntity,
    required this.status,
    required this.progress,
    required this.daysCompleted,
  });
}
