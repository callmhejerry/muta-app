// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workoutplan_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkoutplanResponseDto _$WorkoutplanResponseDtoFromJson(
  Map<String, dynamic> json,
) => _WorkoutplanResponseDto(
  id: WorkoutplanResponseDto._readId(json, '_id') as String,
  title: json['title'] as String,
  description: json['description'] as String,
  level: json['level'] as String?,
  duration:
      (WorkoutplanResponseDto._readDuration(json, 'durationInDays') as num)
          .toInt(),
  image: WorkoutplanResponseDto._readImage(json, 'image') as String?,
  roundsCount: (json['roundsCount'] as num?)?.toInt() ?? 0,
  totalRatings: (json['totalRatings'] as num?)?.toInt() ?? 0,
  totalUsers: (WorkoutplanResponseDto._readUsers(json, 'numberOfUsers') as num)
      .toInt(),
  calories: (json['calories'] as num?)?.toInt() ?? 0,
  status: json['status'] as String,
  planRounds: (json['planRounds'] as List<dynamic>)
      .map((e) => WorkoutPlanProgramDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

_WorkoutPlanProgramDto _$WorkoutPlanProgramDtoFromJson(
  Map<String, dynamic> json,
) => _WorkoutPlanProgramDto(
  id: json['_id'] as String,
  workoutExercise: (json['rounds'] as List<dynamic>)
      .map((e) => WorkoutExerciseDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  dayLabel: json['dayLabel'] as String?,
  dateLabel: json['dayDate'] as String?,
);

_WorkoutExerciseDto _$WorkoutExerciseDtoFromJson(Map<String, dynamic> json) =>
    _WorkoutExerciseDto(
      id: json['_id'] as String,
      title: json['title'] as String,
      duration: (json['duration'] as num?)?.toInt(),
      set: (json['set'] as num?)?.toInt(),
      animation: json['animation'] as String?,
      youtubeLink: json['youtubeLink'] as String?,
      workoutExerciseType: json['workoutExerciseType'] as String,
      reps: (json['reps'] as num?)?.toInt(),
      restBetweenSet: (json['restBetweenSet'] as num?)?.toInt(),
      instruction: json['instruction'] as String,
      commonMistakesToAvoid:
          (json['commonMistakesToAvoid'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      breathingTips:
          (json['breathingTips'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      focusArea:
          (json['focusArea'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          [],
      status: json['status'] as String?,
      image: WorkoutExerciseDto._readImage(json, 'image') as String?,
    );
