import 'package:muta_app/features/workout_plans/data/dto/workoutplan_response_dto.dart';
import 'package:muta_app/features/workout_plans/entities/active_workout_plan_entity.dart';

class ActiveWorkoutPlanResponseDto {
  final String id;
  final String status;
  final int daysCompleted;
  final List<WorkoutPlanProgramDto> dailyWorkoutProgress;
  final WorkoutplanResponseDto workoutPlan;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime startAt;

  ActiveWorkoutPlanResponseDto({
    required this.id,
    required this.dailyWorkoutProgress,
    required this.workoutPlan,
    required this.daysCompleted,
    required this.status,
    required this.updatedAt,
    required this.createdAt,
    required this.startAt,
  });

  factory ActiveWorkoutPlanResponseDto.fromJson(Map<String, dynamic> json) {
    return ActiveWorkoutPlanResponseDto(
      id: json['_id'],
      updatedAt: DateTime.tryParse(json['updatedAt']) ?? DateTime.now(),
      createdAt: DateTime.tryParse(json['createdAt']) ?? DateTime.now(),
      status: json['status'],
      startAt: DateTime.parse(json['startDate']).toLocal(),
      daysCompleted: json['daysCompleted'] ?? 0,
      dailyWorkoutProgress: WorkoutPlanProgramDto.toList(json['planRounds']),
      workoutPlan: WorkoutplanResponseDto.fromJson(json['workoutPlanId']),
    );
  }

  ActiveWorkoutPlanEntity toEntity() {
    final currentDay = DateTime.now().difference(startAt).inDays;
    return ActiveWorkoutPlanEntity(
      currentDay: currentDay,
      workoutPlanEntity: workoutPlan.toWorkoutPlanEntity(),
      status: status,
      daysCompleted: daysCompleted,
      progress: List.generate(dailyWorkoutProgress.length, (index) {
        return dailyWorkoutProgress[index].toDailyWorkoutPlan(
          index + 1,
          dailyWorkoutProgress[index].dayLabel,
          dailyWorkoutProgress[index].dateLabel,
        );
      }),
    );
  }

  static List<ActiveWorkoutPlanResponseDto> toList(List workoutPlans) {
    return workoutPlans
        .map(
          (workoutPlan) => ActiveWorkoutPlanResponseDto.fromJson(workoutPlan),
        )
        .toList();
  }
}
