// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallUpdate _$CallUpdateFromJson(Map<String, dynamic> json) => _CallUpdate(
  callId: json['callId'] as String,
  callStatus: $enumDecode(_$CallStatusEnumMap, json['callStatus']),
);

Map<String, dynamic> _$CallUpdateToJson(_CallUpdate instance) =>
    <String, dynamic>{
      'callId': instance.callId,
      'callStatus': _$CallStatusEnumMap[instance.callStatus]!,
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
