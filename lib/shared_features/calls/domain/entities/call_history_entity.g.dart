// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallHistoryEntity _$CallHistoryEntityFromJson(Map<String, dynamic> json) =>
    _CallHistoryEntity(
      callId: json['callId'] as String,
      channelId: json['channelId'] as String,
      callStatus: $enumDecode(_$CallStatusEnumMap, json['callStatus']),
      caller: CallUserEntity.fromJson(json['caller'] as Map<String, dynamic>),
      receiver: CallUserEntity.fromJson(
        json['receiver'] as Map<String, dynamic>,
      ),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      callType: $enumDecode(_$CallTypeEnumMap, json['callType']),
      hasRead: json['hasRead'] as bool,
    );

Map<String, dynamic> _$CallHistoryEntityToJson(_CallHistoryEntity instance) =>
    <String, dynamic>{
      'callId': instance.callId,
      'channelId': instance.channelId,
      'callStatus': _$CallStatusEnumMap[instance.callStatus]!,
      'caller': instance.caller.toJson(),
      'receiver': instance.receiver.toJson(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'startTime': instance.startTime?.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'callType': _$CallTypeEnumMap[instance.callType]!,
      'hasRead': instance.hasRead,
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

const _$CallTypeEnumMap = {
  CallType.audio: 'audio',
  CallType.video: 'video',
  CallType.unknown: 'unknown',
};
