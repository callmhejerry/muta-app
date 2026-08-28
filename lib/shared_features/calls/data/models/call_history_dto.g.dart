// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_history_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CallHistoryDto _$CallHistoryDtoFromJson(Map<String, dynamic> json) =>
    _CallHistoryDto(
      id: json['_id'] as String? ?? '',
      callId: json['callId'] as String? ?? '',
      channelId: json['channelId'] as String? ?? '',
      callStatus: json['status'] as String,
      caller: CallUserDto.fromJson(json['callerId'] as Map<String, dynamic>),
      receiver: CallUserDto.fromJson(
        json['receiverId'] as Map<String, dynamic>,
      ),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      callType: json['callType'] as String,
      isRead: json['isRead'] as bool,
    );
