// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_challenge_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeeklyChallengeResponseDto _$WeeklyChallengeResponseDtoFromJson(
  Map<String, dynamic> json,
) => _WeeklyChallengeResponseDto(
  weeklyChallenge: json['weeklyChallenge'] == null
      ? null
      : WeeklyChallengeDto.fromJson(
          json['weeklyChallenge'] as Map<String, dynamic>,
        ),
  dailyStreak: (json['dailyStreak'] as num).toInt(),
  weeklyStreak: (json['weeklyStreak'] as num).toInt(),
);

_WeeklyChallengeDto _$WeeklyChallengeDtoFromJson(Map<String, dynamic> json) =>
    _WeeklyChallengeDto(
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
      endDate: json['endDate'] as String,
      weeklyCount: (json['weeklyCount'] as num).toInt(),
      v: (json['__v'] as num).toInt(),
    );
