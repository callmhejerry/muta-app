// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_challenge_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailyChallengeResponseDto _$DailyChallengeResponseDtoFromJson(
  Map<String, dynamic> json,
) => _DailyChallengeResponseDto(
  dailyChallenge: json['dailyChallenge'] == null
      ? null
      : DailyChallengeDto.fromJson(
          json['dailyChallenge'] as Map<String, dynamic>,
        ),
  dailyStreak: (json['dailyStreak'] as num).toInt(),
  weeklyStreak: (json['weeklyStreak'] as num).toInt(),
);

_DailyChallengeDto _$DailyChallengeDtoFromJson(Map<String, dynamic> json) =>
    _DailyChallengeDto(
      status: json['status'] as String,
      id: json['_id'] as String,
      title: json['title'] as String,
      goal: json['goal'] as String,
      duration: (json['duration'] as num).toInt(),
      durationUnit: json['durationUnit'] as String,
      type: json['type'] as String,
      difficulty: json['difficulty'] as String,
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      startDate: json['startDate'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: (json['__v'] as num).toInt(),
    );

_TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => _TaskDto(
  buttonLabel: json['buttonLabel'] as String,
  title: json['title'] as String,
  status: json['status'] as String,
  id: json['_id'] as String,
);
