import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

import '../../entities/workout_exercise_entity.dart';

class WorkoutplanResponseDto {
  final String id;
  final String? image;
  final String title;
  final String description;
  final String status;
  final WorkoutCategoryEntity category;
  final int calories;
  final int roundsCount;
  final int duration;
  final String level;
  final dynamic averageRating;
  final dynamic totalRatings;
  final int totalUsers;
  final List<WorkoutPlanProgramDto> planRounds;

  WorkoutplanResponseDto({
    required this.averageRating,
    required this.calories,
    required this.category,
    required this.description,
    required this.duration,
    required this.id,
    required this.image,
    required this.level,
    required this.planRounds,
    required this.roundsCount,
    required this.status,
    required this.title,
    required this.totalUsers,
    required this.totalRatings,
  });

  factory WorkoutplanResponseDto.fromJson(Map<String, dynamic> json) {
    json = json['workoutPlanId'] is Map ? json['workoutPlanId'] : json;
    return WorkoutplanResponseDto(
      averageRating: json['averageRating'] ?? 0,
      calories: json['calories'] ?? 0,
      category:
          json['category'] is Map
              ? WorkoutCategoryEntity.fromJson(json['category'])
              : WorkoutCategoryEntity(
                id: json['category'] ?? "",
                title: json['category'] ?? "",
              ),
      description: json['description'],
      duration: json['durationInDays'] ?? json['duration'] ?? 0,
      id: json['_id'] ?? json['workoutPlanId'] ?? '',
      image: json['image']['imageUrl'],
      level: json['level'] ?? '',
      planRounds: WorkoutPlanProgramDto.toList(json['planRounds']),
      roundsCount: json['roundsCount'] ?? 0,
      status: json['status'],
      title: json['title'],
      totalRatings: json['totalRatings'],
      totalUsers: json['numberOfUsers'] ?? json['userCount'] ?? 0,
    );
  }

  static List<WorkoutplanResponseDto> toist(List workouts) {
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
          return planRounds[index].toDailyWorkoutPlan(index + 1);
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

class WorkoutPlanProgramDto {
  final String id;
  final List<WorkoutExerciseDto> workoutExercise;

  WorkoutPlanProgramDto({required this.id, required this.workoutExercise});

  factory WorkoutPlanProgramDto.fromJson(Map<String, dynamic> json) {
    return WorkoutPlanProgramDto(
      id: json['_id'],
      workoutExercise: WorkoutExerciseDto.toList(json['rounds']),
    );
  }

  static List<WorkoutPlanProgramDto> toList(List workoutPrograms) {
    return workoutPrograms
        .map((p) => WorkoutPlanProgramDto.fromJson(p))
        .toList();
  }

  DailyWorkoutPlanEntity toDailyWorkoutPlan(int dayNumber) {
    return DailyWorkoutPlanEntity(
      dayNumber: dayNumber,
      id: id,
      exercises:
          workoutExercise.map((ex) => ex.toWorkoutExerciseEntity()).toList(),
      date: DateTime.now(), //todo: replace this with the actual date
    );
  }
}

class WorkoutExerciseDto {
  final String title;
  final int? duration;
  final int? set;
  final String? animation;
  final String? youtubeLink;
  final String workoutExerciseType;
  final int? reps;
  final int restBetweenSet;
  final String instruction;
  final List<String> commonMistakesToAvoid;
  final List<String> breathingTips;
  final List<Map<String, dynamic>> focusArea;
  final String status;
  final String id;
  final String? image;

  WorkoutExerciseDto({
    required this.animation,
    required this.breathingTips,
    required this.workoutExerciseType,
    required this.commonMistakesToAvoid,
    required this.duration,
    required this.focusArea,
    required this.id,
    required this.instruction,
    required this.reps,
    required this.restBetweenSet,
    required this.set,
    required this.status,
    required this.title,
    required this.image,
    required this.youtubeLink,
  });

  factory WorkoutExerciseDto.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseDto(
      image: json['image'] != null ? json['image']['imageUrl'] : null,
      workoutExerciseType: json['workoutExerciseType'],
      animation: json['animation'],
      breathingTips: List<String>.from(json['breathingTips']),
      commonMistakesToAvoid: List<String>.from(json['commonMistakesToAvoid']),
      duration: json['duration'],
      youtubeLink: json['youtubeLink'],
      focusArea:
          json['focusArea'] != null
              ? List<Map<String, dynamic>>.from(json['focusArea'])
              : [],
      id: json['_id'],
      instruction: json['instruction'],
      reps: json['reps'],
      restBetweenSet: json['restBetweenSet'],
      set: json['set'],
      status: json['status'],
      title: json['title'],
    );
  }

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
      status: status,
      ytLink: youtubeLink,
      breathingTips: breathingTips,
      durationInSecs: duration,
      focusArea:
          focusArea
              .map(
                (fa) => WorkoutExerciseFocusArea(
                  isSelected: fa['impact'] == "high" ? true : false,
                  title: fa["value"],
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
