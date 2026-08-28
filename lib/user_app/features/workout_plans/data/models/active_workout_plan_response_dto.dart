import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/data/models/workoutplan_response_dto.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';

part 'active_workout_plan_response_dto.freezed.dart';
part 'active_workout_plan_response_dto.g.dart';

@Freezed(toJson: false)
abstract class ActiveWorkoutPlanResponseDto
    with _$ActiveWorkoutPlanResponseDto {
  const ActiveWorkoutPlanResponseDto._();

  const factory ActiveWorkoutPlanResponseDto({
    @JsonKey(name: '_id') required String id,
    required String status,
    @JsonKey(defaultValue: 0) required int daysCompleted,
    @JsonKey(name: 'planRounds')
    required List<WorkoutPlanProgramDto> dailyWorkoutProgress,
    @JsonKey(name: 'workoutPlanId') required WorkoutplanResponseDto workoutPlan,
    @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)
    required DateTime createdAt,
    @JsonKey(fromJson: ActiveWorkoutPlanResponseDto._parseDate)
    required DateTime updatedAt,
    @JsonKey(
      name: 'startDate',
      fromJson: ActiveWorkoutPlanResponseDto._parseLocal,
    )
    required DateTime startAt,
  }) = _ActiveWorkoutPlanResponseDto;

  static DateTime _parseDate(String? dateStr) => dateStr != null
      ? (DateTime.tryParse(dateStr) ?? DateTime.now())
      : DateTime.now();
  static DateTime _parseLocal(String dateStr) =>
      DateTime.parse(dateStr).toLocal();

  factory ActiveWorkoutPlanResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveWorkoutPlanResponseDtoFromJson(json);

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
          (workoutPlan) => ActiveWorkoutPlanResponseDto.fromJson(
            workoutPlan as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
