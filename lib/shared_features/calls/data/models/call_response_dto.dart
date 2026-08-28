import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';
import 'dart:convert';

part 'call_response_dto.freezed.dart';

@Freezed(toJson: false)
abstract class CallResponseDto with _$CallResponseDto {
  const CallResponseDto._();

  const factory CallResponseDto({
    String? token,
    @JsonKey(name: '_id') required String callId,
    required String channelId,
    dynamic agoraUid,
    required dynamic caller,
    required dynamic receiver,
    required String callType,
    required String callStatus,
    String? jwtToken,
  }) = _CallResponseDto;

  factory CallResponseDto.fromJson(Map<String, dynamic> json) {
    String cId = json['callId'] ?? json['_id'] ?? '';
    return CallResponseDto(
      token: json['token'],
      jwtToken: json['jwtToken'],
      callId: cId,
      agoraUid: json['agoraUid'],
      channelId: json['channelId'] ?? '',
      caller: json['caller'],
      receiver: json['receiver'],
      callType: json['callType'] ?? 'audio',
      callStatus: json['callStatus'] ?? 'incoming',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'jwtToken': jwtToken,
      'callId': callId,
      'agoraUid': agoraUid,
      'channelId': channelId,
      'caller': caller,
      'receiver': receiver,
      'callType': callType,
      'callStatus': callStatus,
    };
  }

  CallEntity toCallEntity() {
    CallParticipantDto callerDto;
    if (caller is String) {
      callerDto = CallParticipantDto.fromJson(jsonDecode(caller));
    } else {
      callerDto = CallParticipantDto.fromJson(caller as Map<String, dynamic>);
    }

    CallParticipantDto receiverDto;
    if (receiver is String) {
      receiverDto = CallParticipantDto.fromJson(jsonDecode(receiver));
    } else {
      receiverDto = CallParticipantDto.fromJson(
        receiver as Map<String, dynamic>,
      );
    }

    int? parsedAgoraUid;
    if (agoraUid is String) {
      parsedAgoraUid = int.tryParse(agoraUid);
    } else if (agoraUid is int) {
      parsedAgoraUid = agoraUid;
    }

    return CallEntity(
      token: token,
      agoraUid: parsedAgoraUid,
      callId: callId,
      channelId: channelId,
      callInitiator: callerDto.toCallUserEntity(),
      callRecipient: receiverDto.toCallUserEntity(),
      callType: CallType.values.byName(callType),
      callStatus: CallStatus.values.byName(callStatus),
    );
  }
}

@Freezed(toJson: false)
abstract class CallParticipantDto with _$CallParticipantDto {
  const CallParticipantDto._();

  const factory CallParticipantDto({
    required String userId,
    @JsonKey(name: 'firstName') required String name,
    dynamic image,
  }) = _CallParticipantDto;

  factory CallParticipantDto.fromJson(Map<String, dynamic> json) {
    return CallParticipantDto(
      userId: json['userId'] as String? ?? '',
      name: json['firstName'] as String? ?? '',
      image: json['image'],
    );
  }

  CallUserEntity toCallUserEntity() {
    String? imageUrl;
    if (image is Map && (image as Map).containsKey('imageUrl')) {
      imageUrl = (image as Map)['imageUrl'];
    } else if (image is String) {
      imageUrl = image;
    }
    return CallUserEntity(userId: userId, userName: name, imageUrl: imageUrl);
  }
}
