import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_exercise_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

part 'workoutplan_response_dto.freezed.dart';
part 'workoutplan_response_dto.g.dart';

class WorkoutplanResponseDto {
  final String id;
  final String title;
  final String description;
  final String? level;
  final int duration;
  final String? image;
  final int roundsCount;
  final int totalRatings;
  final int totalUsers;
  final int calories;
  final String status;
  final List<WorkoutPlanProgramDto> planRounds;

  WorkoutplanResponseDto({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.duration,
    required this.image,
    required this.roundsCount,
    required this.totalRatings,
    required this.totalUsers,
    required this.calories,
    required this.status,
    required this.planRounds,
  });

  factory WorkoutplanResponseDto.fromJson(Map<String, dynamic> json) {
    return WorkoutplanResponseDto(
      id: json['_id'] ?? json["workoutPlanId"],
      title: json['title'] ?? json["workoutPlanId"]["title"],
      description: json['description'] ?? json["workoutPlanId"]["description"],
      level: json['level'] ?? json['workoutPlanId']['level'],
      duration: json['duration'] ?? json['workoutPlanId']['durationInDays'],
      image: WorkoutplanResponseDto._getImage(json),
      roundsCount:
          json['roundsCount'] ??
          (json['planRounds'] != null
              ? (json['planRounds'] as List).length
              : 0),
      totalRatings:
          json['totalRatings'] ?? json['workoutPlanId']['totalRatings'],
      totalUsers:
          json['userCount'] ??
          json['numberOfUsers'] ??
          json['workoutPlanId']['numberOfUsers'] ??
          0,
      calories: json['calories'] ?? json["workoutPlanId"]["calories"],
      status: json['status'] ?? json['workoutPlanId']['status'],
      planRounds: WorkoutPlanProgramDto.toList(json['planRounds']),
    );
  }

  static String? _getImage(Map<String, dynamic> json) {
    if (json['image'] != null) {
      return json['image']['imageUrl'];
    }
    if (json['workoutPlanId'] != null || json["workoutPlanId"] is Map) {
      return json['workoutPlanId']['image']['imageUrl'];
    }

    return null;
  }

  static List<WorkoutplanResponseDto> toList(List workouts) {
    return workouts
        .map((w) => WorkoutplanResponseDto.fromJson(w as Map<String, dynamic>))
        .toList();
  }

  WorkoutPlanEntity toWorkoutPlanEntity() {
    return WorkoutPlanEntity(
      id: id,
      description: description,
      image: image,
      dailyWorkoutPlan: List<DailyWorkoutPlanEntity>.generate(
        planRounds.length,
        (index) {
          return planRounds[index].toDailyWorkoutPlan(
            index + 1,
            planRounds[index].dayLabel,
            planRounds[index].dateLabel,
          );
        },
      ),
      title: title,
      averageTimeInMinutes: duration,
      caloriesToBurn: calories,
      category: WorkoutCategoryEntity.sample,
      rating: totalRatings,
      users: totalUsers,
    );
  }
}

@Freezed(toJson: false)
abstract class WorkoutPlanProgramDto with _$WorkoutPlanProgramDto {
  const WorkoutPlanProgramDto._();

  const factory WorkoutPlanProgramDto({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'rounds') required List<WorkoutExerciseDto> workoutExercise,
    required String? dayLabel,
    @JsonKey(name: 'dayDate') required String? dateLabel,
  }) = _WorkoutPlanProgramDto;

  factory WorkoutPlanProgramDto.fromJson(Map<String, dynamic> json) =>
      _$WorkoutPlanProgramDtoFromJson(json);

  static List<WorkoutPlanProgramDto> toList(List workoutPrograms) {
    return workoutPrograms
        .map((p) => WorkoutPlanProgramDto.fromJson(p as Map<String, dynamic>))
        .toList();
  }

  DailyWorkoutPlanEntity toDailyWorkoutPlan(
    int dayNumber,
    String? dayLabel,
    String? dateLabel,
  ) {
    return DailyWorkoutPlanEntity(
      dayNumber: dayNumber,
      dateLabel: dateLabel,
      dayLabel: dayLabel,
      id: id,
      date: DateTime.now().add(Duration(days: dayNumber - 1)),
      exercises: workoutExercise
          .map((ex) => ex.toWorkoutExerciseEntity())
          .toList(),
    );
  }
}

@Freezed(toJson: false)
abstract class WorkoutExerciseDto with _$WorkoutExerciseDto {
  const WorkoutExerciseDto._();

  const factory WorkoutExerciseDto({
    @JsonKey(name: '_id') required String id,
    required String title,
    required int? duration,
    required int? set,
    required String? animation,
    required String? youtubeLink,
    required String workoutExerciseType,
    required int? reps,
    required int? restBetweenSet,
    required String instruction,
    @JsonKey(defaultValue: []) required List<String> commonMistakesToAvoid,
    @JsonKey(defaultValue: []) required List<String> breathingTips,
    @JsonKey(defaultValue: []) required List<Map<String, dynamic>> focusArea,
    required String? status,
    @JsonKey(readValue: WorkoutExerciseDto._readImage) required String? image,
  }) = _WorkoutExerciseDto;

  static dynamic _readImage(Map json, String key) =>
      json['image'] != null ? json['image']['imageUrl'] : null;

  factory WorkoutExerciseDto.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseDtoFromJson(json);

  static List<WorkoutExerciseDto> toList(List workouts) {
    return workouts
        .map((w) => WorkoutExerciseDto.fromJson(w as Map<String, dynamic>))
        .toList();
  }

  WorkoutExerciseEntity toWorkoutExerciseEntity() {
    return WorkoutExerciseEntity(
      isCompleted: status == 'completed',
      image: image,
      animation: animation,
      id: id,
      restBetweenSet: restBetweenSet,
      set: set,
      status: status ?? '',
      ytLink: youtubeLink,
      breathingTips: breathingTips,
      durationInSecs: duration,
      focusArea: focusArea
          .map(
            (fa) => WorkoutExerciseFocusArea(
              isSelected: fa['impact'] == "high" ? true : false,
              title: fa["value"] as String? ?? '',
            ),
          )
          .toList(),
      instruction: instruction,
      mistakesToAvoid: commonMistakesToAvoid,
      name: title,
      reps: reps,
      type: workoutType,
    );
  }

  WorkoutExerciseType get workoutType {
    if (workoutExerciseType == 'time') {
      return WorkoutExerciseType.timeBased;
    }
    return WorkoutExerciseType.repsBased;
  }
}
