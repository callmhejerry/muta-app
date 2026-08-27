import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/workout_plans/data/models/workoutplan_response_dto.dart';
import 'package:muta_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';

part 'active_workout_plan_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class ActiveWorkoutPlanResponseDto {
  @JsonKey(name: '_id')
  final String id;
  
  final String status;
  
  @JsonKey(defaultValue: 0)
  final int daysCompleted;
  
  @JsonKey(name: 'planRounds')
  final List<WorkoutPlanProgramDto> dailyWorkoutProgress;
  
  @JsonKey(name: 'workoutPlanId')
  final WorkoutplanResponseDto workoutPlan;
  
  @JsonKey(fromJson: _parseDate)
  final DateTime createdAt;
  
  @JsonKey(fromJson: _parseDate)
  final DateTime updatedAt;
  
  @JsonKey(name: 'startDate', fromJson: _parseLocal)
  final DateTime startAt;

  ActiveWorkoutPlanResponseDto({
    required this.id,
    required this.status,
    required this.daysCompleted,
    required this.dailyWorkoutProgress,
    required this.workoutPlan,
    required this.createdAt,
    required this.updatedAt,
    required this.startAt,
  });

  static DateTime _parseDate(String? dateStr) => dateStr != null ? (DateTime.tryParse(dateStr) ?? DateTime.now()) : DateTime.now();
  static DateTime _parseLocal(String dateStr) => DateTime.parse(dateStr).toLocal();

  factory ActiveWorkoutPlanResponseDto.fromJson(Map<String, dynamic> json) => _$ActiveWorkoutPlanResponseDtoFromJson(json);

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
