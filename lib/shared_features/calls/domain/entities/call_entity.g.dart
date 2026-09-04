// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallEntity _$CallEntityFromJson(Map<String, dynamic> json) => _CallEntity(
  callId: json['callId'] as String,
  channelId: json['channelId'] as String,
  token: json['token'] as String?,
  agoraUid: (json['agoraUid'] as num?)?.toInt(),
  callInitiator: CallUserEntity.fromJson(
    json['callInitiator'] as Map<String, dynamic>,
  ),
  callRecipient: CallUserEntity.fromJson(
    json['callRecipient'] as Map<String, dynamic>,
  ),
  callType: $enumDecode(_$CallTypeEnumMap, json['callType']),
  callStatus: $enumDecode(_$CallStatusEnumMap, json['callStatus']),
);

Map<String, dynamic> _$CallEntityToJson(_CallEntity instance) =>
    <String, dynamic>{
      'callId': instance.callId,
      'channelId': instance.channelId,
      'token': instance.token,
      'agoraUid': instance.agoraUid,
      'callInitiator': instance.callInitiator.toJson(),
      'callRecipient': instance.callRecipient.toJson(),
      'callType': _$CallTypeEnumMap[instance.callType]!,
      'callStatus': _$CallStatusEnumMap[instance.callStatus]!,
    };

const _$CallTypeEnumMap = {
  CallType.audio: 'audio',
  CallType.video: 'video',
  CallType.unknown: 'unknown',
};

const _$CallStatusEnumMap = {
  CallStatus.incoming: 'incoming',
  CallStatus.outgoing: 'outgoing',
  CallStatus.missed: 'missed',
  CallStatus.rejected: 'rejected',
  CallStatus.ringing: 'ringing',
  CallStatus.answered: 'answered',
  CallStatus.ended: 'ended',
  CallStatus.scheduled: 'scheduled',
};
