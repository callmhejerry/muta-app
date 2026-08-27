// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallResponseDto _$CallResponseDtoFromJson(Map<String, dynamic> json) =>
    CallResponseDto(
      token: json['token'] as String?,
      callId: json['_id'] as String,
      agoraUid: json['agoraUid'],
      channelId: json['channelId'] as String,
      caller: json['caller'],
      receiver: json['receiver'],
      jwtToken: json['jwtToken'] as String?,
      callType: json['callType'] as String,
      callStatus: json['callStatus'] as String,
    );

CallParticipantDto _$CallParticipantDtoFromJson(Map<String, dynamic> json) =>
    CallParticipantDto(
      userId: json['userId'] as String,
      name: json['firstName'] as String,
      image: json['image'],
    );
