// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_challenge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChallengeTaskEntity _$ChallengeTaskEntityFromJson(Map<String, dynamic> json) =>
    _ChallengeTaskEntity(
      buttonTitle: json['buttonTitle'] as String,
      title: json['title'] as String,
      id: json['id'] as String,
      status: $enumDecode(_$ChallengeTaskEntityStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$ChallengeTaskEntityToJson(
  _ChallengeTaskEntity instance,
) => <String, dynamic>{
  'buttonTitle': instance.buttonTitle,
  'title': instance.title,
  'id': instance.id,
  'status': instance.status.toJson(),
};

const _$ChallengeTaskEntityStatusEnumMap = {
  ChallengeTaskEntityStatus.done: 'done',
  ChallengeTaskEntityStatus.notDone: 'notDone',
  ChallengeTaskEntityStatus.loading: 'loading',
  ChallengeTaskEntityStatus.none: 'none',
};

_DailyChallengeEntity _$DailyChallengeEntityFromJson(
  Map<String, dynamic> json,
) => _DailyChallengeEntity(
  date: DateTime.parse(json['date'] as String),
  streak: (json['streak'] as num).toInt(),
  title: json['title'] as String,
  goal: json['goal'] as String,
  durationInMinutes: (json['durationInMinutes'] as num).toInt(),
  difficulty: json['difficulty'] as String,
  tasks: (json['tasks'] as List<dynamic>)
      .map((e) => ChallengeTaskEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  challengeStatus: $enumDecode(
    _$ChallengeStatusEnumMap,
    json['challengeStatus'],
  ),
  id: json['id'] as String,
);

Map<String, dynamic> _$DailyChallengeEntityToJson(
  _DailyChallengeEntity instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'streak': instance.streak,
  'title': instance.title,
  'goal': instance.goal,
  'durationInMinutes': instance.durationInMinutes,
  'difficulty': instance.difficulty,
  'tasks': instance.tasks.map((e) => e.toJson()).toList(),
  'challengeStatus': instance.challengeStatus.toJson(),
  'id': instance.id,
};

const _$ChallengeStatusEnumMap = {
  ChallengeStatus.started: 'started',
  ChallengeStatus.completed: 'completed',
  ChallengeStatus.notStarted: 'notStarted',
  ChallengeStatus.ended: 'ended',
};
