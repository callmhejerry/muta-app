// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_call_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduledCallEntity _$ScheduledCallEntityFromJson(Map<String, dynamic> json) =>
    _ScheduledCallEntity(
      callDate: DateTime.parse(json['callDate'] as String),
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      description: json['description'] as String,
      callDetails: CallEntity.fromJson(
        json['callDetails'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ScheduledCallEntityToJson(
  _ScheduledCallEntity instance,
) => <String, dynamic>{
  'callDate': instance.callDate.toIso8601String(),
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'description': instance.description,
  'callDetails': instance.callDetails.toJson(),
};
