// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_guidance_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoachGuidanceEntity _$CoachGuidanceEntityFromJson(Map<String, dynamic> json) =>
    _CoachGuidanceEntity(
      id: json['id'] as String,
      text: json['text'] as String,
      status: $enumDecode(_$CoachGuidanceStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      previousAction: json['previousAction'] as String?,
    );

Map<String, dynamic> _$CoachGuidanceEntityToJson(
  _CoachGuidanceEntity instance,
) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'status': _$CoachGuidanceStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt.toIso8601String(),
  'previousAction': instance.previousAction,
};

const _$CoachGuidanceStatusEnumMap = {
  CoachGuidanceStatus.sending: 'sending',
  CoachGuidanceStatus.sent: 'sent',
  CoachGuidanceStatus.failed: 'failed',
  CoachGuidanceStatus.pending: 'pending',
  CoachGuidanceStatus.seen: 'seen',
  CoachGuidanceStatus.done: 'done',
};
