import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';

part 'active_workout_plan_entity.freezed.dart';

@freezed
abstract class ActiveWorkoutPlanEntity with _$ActiveWorkoutPlanEntity {
  const factory ActiveWorkoutPlanEntity({
    required WorkoutPlanEntity workoutPlanEntity,
    required int currentDay,
    required String status,
    required List<DailyWorkoutPlanEntity> progress,
    required int daysCompleted,
  }) = _ActiveWorkoutPlanEntity;
}
