// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_history_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallHistoryDto _$CallHistoryDtoFromJson(Map<String, dynamic> json) =>
    CallHistoryDto(
      id: json['_id'] as String? ?? '',
      callId: json['callId'] as String? ?? '',
      channelId: json['channelId'] as String? ?? '',
      callStatus: json['callStatus'] as String,
      caller: CallUserDto.fromJson(json['caller'] as Map<String, dynamic>),
      receiver: CallUserDto.fromJson(json['receiver'] as Map<String, dynamic>),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      callType: json['callType'] as String,
      hasRead: json['hasRead'] as bool,
    );

CallUserDto _$CallUserDtoFromJson(Map<String, dynamic> json) => CallUserDto(
  id: json['_id'] as String,
  firstName: json['firstName'] as String? ?? '',
  lastName: json['lastName'] as String? ?? '',
  imageUrl: json['imageUrl'] as String?,
);
