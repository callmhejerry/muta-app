// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_workout_plan_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveWorkoutPlanResponseDto _$ActiveWorkoutPlanResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ActiveWorkoutPlanResponseDto(
  id: json['_id'] as String,
  status: json['status'] as String,
  daysCompleted: (json['daysCompleted'] as num?)?.toInt() ?? 0,
  dailyWorkoutProgress: (json['planRounds'] as List<dynamic>)
      .map((e) => WorkoutPlanProgramDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  workoutPlan: WorkoutplanResponseDto.fromJson(
    json['workoutPlanId'] as Map<String, dynamic>,
  ),
  createdAt: ActiveWorkoutPlanResponseDto._parseDate(
    json['createdAt'] as String?,
  ),
  updatedAt: ActiveWorkoutPlanResponseDto._parseDate(
    json['updatedAt'] as String?,
  ),
  startAt: ActiveWorkoutPlanResponseDto._parseLocal(
    json['startDate'] as String,
  ),
);
