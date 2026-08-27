// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_call_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduledCallDto _$ScheduledCallDtoFromJson(Map<String, dynamic> json) =>
    ScheduledCallDto(
      callDate: json['callDate'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      description: json['description'] as String?,
      callDetails: ScheduleCallResponseDto.fromJson(
        json['call'] as Map<String, dynamic>,
      ),
    );

ScheduleCallUserResponse _$ScheduleCallUserResponseFromJson(
  Map<String, dynamic> json,
) => ScheduleCallUserResponse(
  id: json['_id'] as String,
  image: json['image'],
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String?,
);

ScheduleCallResponseDto _$ScheduleCallResponseDtoFromJson(
  Map<String, dynamic> json,
) => ScheduleCallResponseDto(
  id: json['_id'] as String,
  caller: json['caller'],
  receiver: json['receiver'],
  status: json['status'] as String,
  callType: json['callType'] as String,
  channelId: json['channelId'] as String,
);
