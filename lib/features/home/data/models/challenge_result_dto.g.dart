// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_result_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChallengeResultDto _$ChallengeResultDtoFromJson(Map<String, dynamic> json) =>
    ChallengeResultDto(
      status: json['status'] as String,
      streak: (json['streak'] as num).toInt(),
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      dailyStreak: (json['dailyStreak'] as num).toInt(),
      weeklyStreak: (json['weeklyStreak'] as num).toInt(),
    );
