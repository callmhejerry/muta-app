import 'package:muta_app/features/workout_plans/data/dto/workoutplan_response_dto.dart';
import 'package:muta_app/features/workout_plans/entities/active_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

class ActiveWorkoutPlanResponseDto {
  final String id;
  final String startDate;
  final String endDate;
  final WorkoutPlanProgramDto currentRound;
  final WorkoutplanResponseDto workoutPlan;

  ActiveWorkoutPlanResponseDto({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.currentRound,
    required this.workoutPlan,
  });

  factory ActiveWorkoutPlanResponseDto.fromJson(Map<String, dynamic> json) {
    return ActiveWorkoutPlanResponseDto(
      id: json['_id'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      currentRound: WorkoutPlanProgramDto.fromJson(json['currentRound']),
      workoutPlan: WorkoutplanResponseDto.fromJson(json['workoutPlan']),
    );
  }

  ActiveWorkoutPlanEntity toEntity() {
    // todo: get the correct one
    return ActiveWorkoutPlanEntity(
      currentDay: 5,
      workoutPlanEntity: WorkoutPlanEntity.sample,
      status: "in-progress",
      progress: WorkoutPlanEntity.sample.dailyWorkoutPlan,
    );
  }
}
