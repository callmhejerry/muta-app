// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_call_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScheduledCallDto _$ScheduledCallDtoFromJson(Map<String, dynamic> json) =>
    _ScheduledCallDto(
      callDate: json['callDate'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      description: json['description'] as String?,
      callDetails: ScheduleCallResponseDto.fromJson(
        json['call'] as Map<String, dynamic>,
      ),
    );
