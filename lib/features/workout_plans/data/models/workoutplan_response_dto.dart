import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/domain/entities/workout_category_entity.dart';
import 'package:muta_app/features/workout_plans/domain/entities/workout_exercise_entity.dart';
import 'package:muta_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

part 'workoutplan_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class WorkoutplanResponseDto {
  @JsonKey(name: '_id', readValue: _readId)
  final String id;
  
  final String title;
  final String description;
  final String? level;
  
  @JsonKey(name: 'durationInDays', readValue: _readDuration)
  final int duration;
  
  @JsonKey(readValue: _readImage)
  final String? image;
  
  @JsonKey(name: 'roundsCount', defaultValue: 0)
  final int roundsCount;
  
  @JsonKey(name: 'totalRatings', defaultValue: 0)
  final int totalRatings;
  
  @JsonKey(name: 'numberOfUsers', readValue: _readUsers)
  final int totalUsers;
  
  @JsonKey(name: 'calories', defaultValue: 0)
  final int calories;
  
  final String status;
  
  @JsonKey(name: 'planRounds')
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

  static dynamic _readId(Map json, String key) => json['_id'] ?? json['workoutPlanId'] ?? '';
  static dynamic _readDuration(Map json, String key) => json['durationInDays'] ?? json['duration'] ?? 0;
  static dynamic _readImage(Map json, String key) => json['image'] != null ? json['image']['imageUrl'] : null;
  static dynamic _readUsers(Map json, String key) => json['numberOfUsers'] ?? json['userCount'] ?? 0;

  factory WorkoutplanResponseDto.fromJson(Map<String, dynamic> json) => _$WorkoutplanResponseDtoFromJson(json);

  static List<WorkoutplanResponseDto> toList(List workouts) {
    return workouts.map((w) => WorkoutplanResponseDto.fromJson(w)).toList();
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

@JsonSerializable(createToJson: false)
class WorkoutPlanProgramDto {
  @JsonKey(name: '_id')
  final String id;
  
  @JsonKey(name: 'rounds')
  final List<WorkoutExerciseDto> workoutExercise;
  
  final String? dayLabel;
  
  @JsonKey(name: 'dayDate')
  final String? dateLabel;

  WorkoutPlanProgramDto({
    required this.id,
    required this.workoutExercise,
    required this.dateLabel,
    required this.dayLabel,
  });

  factory WorkoutPlanProgramDto.fromJson(Map<String, dynamic> json) => _$WorkoutPlanProgramDtoFromJson(json);

  static List<WorkoutPlanProgramDto> toList(List workoutPrograms) {
    return workoutPrograms
        .map((p) => WorkoutPlanProgramDto.fromJson(p))
        .toList();
  }

  DailyWorkoutPlanEntity toDailyWorkoutPlan(
    int dayNumber,
    String? dayLabel,
    String? dateLabel,
  ) {
    return DailyWorkoutPlanEntity(
      dayNumber: dayNumber, dateLabel: dateLabel, dayLabel: dayLabel, id: id, date: DateTime.now().add(Duration(days: dayNumber - 1)),
      exercises: workoutExercise
          .map((ex) => ex.toWorkoutExerciseEntity())
          .toList(),
    );
  }
}

@JsonSerializable(createToJson: false)
class WorkoutExerciseDto {
  @JsonKey(name: '_id')
  final String id;
  
  final String title;
  final int? duration;
  final int? set;
  final String? animation;
  final String? youtubeLink;
  final String workoutExerciseType;
  final int? reps;
  final int? restBetweenSet;
  final String instruction;
  
  @JsonKey(defaultValue: [])
  final List<String> commonMistakesToAvoid;
  
  @JsonKey(defaultValue: [])
  final List<String> breathingTips;
  
  @JsonKey(defaultValue: [])
  final List<Map<String, dynamic>> focusArea;
  
  final String? status;
  
  @JsonKey(readValue: _readImage)
  final String? image;

  WorkoutExerciseDto({
    required this.id,
    required this.title,
    required this.duration,
    required this.set,
    required this.animation,
    required this.youtubeLink,
    required this.workoutExerciseType,
    required this.reps,
    required this.restBetweenSet,
    required this.instruction,
    required this.commonMistakesToAvoid,
    required this.breathingTips,
    required this.focusArea,
    required this.status,
    required this.image,
  });
  
  static dynamic _readImage(Map json, String key) => json['image'] != null ? json['image']['imageUrl'] : null;

  factory WorkoutExerciseDto.fromJson(Map<String, dynamic> json) => _$WorkoutExerciseDtoFromJson(json);

  static List<WorkoutExerciseDto> toList(List workouts) {
    return workouts.map((w) => WorkoutExerciseDto.fromJson(w)).toList();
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
