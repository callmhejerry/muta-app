// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_challenge_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WeeklyChallengeEntity _$WeeklyChallengeEntityFromJson(
  Map<String, dynamic> json,
) => _WeeklyChallengeEntity(
  title: json['title'] as String,
  streak: (json['streak'] as num).toInt(),
  id: json['id'] as String,
  difficulty: json['difficulty'] as String,
  week: (json['week'] as num).toInt(),
  startDay: DateTime.parse(json['startDay'] as String),
  endDay: DateTime.parse(json['endDay'] as String),
  goal: json['goal'] as String,
  durationInMinutes: (json['durationInMinutes'] as num).toInt(),
  tasks: (json['tasks'] as List<dynamic>)
      .map((e) => ChallengeTaskEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  challengeStatus: $enumDecode(
    _$ChallengeStatusEnumMap,
    json['challengeStatus'],
  ),
);

Map<String, dynamic> _$WeeklyChallengeEntityToJson(
  _WeeklyChallengeEntity instance,
) => <String, dynamic>{
  'title': instance.title,
  'streak': instance.streak,
  'id': instance.id,
  'difficulty': instance.difficulty,
  'week': instance.week,
  'startDay': instance.startDay.toIso8601String(),
  'endDay': instance.endDay.toIso8601String(),
  'goal': instance.goal,
  'durationInMinutes': instance.durationInMinutes,
  'tasks': instance.tasks.map((e) => e.toJson()).toList(),
  'challengeStatus': instance.challengeStatus.toJson(),
};

const _$ChallengeStatusEnumMap = {
  ChallengeStatus.started: 'started',
  ChallengeStatus.completed: 'completed',
  ChallengeStatus.notStarted: 'notStarted',
  ChallengeStatus.ended: 'ended',
};
