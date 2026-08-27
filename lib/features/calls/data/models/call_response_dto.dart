import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/features/calls/domain/entities/call_user_entity.dart';
import 'dart:convert';

part 'call_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class CallResponseDto {
  final String? token;
  @JsonKey(name: '_id')
  final String callId;
  final String channelId;
  final dynamic agoraUid;
  final dynamic caller;
  final dynamic receiver;
  final String callType;
  final String callStatus;
  final String? jwtToken;

  CallResponseDto({
    this.token,
    required this.callId,
    this.agoraUid,
    required this.channelId,
    required this.caller,
    required this.receiver,
    this.jwtToken,
    required this.callType,
    required this.callStatus,
  });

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
      receiverDto = CallParticipantDto.fromJson(receiver as Map<String, dynamic>);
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

@JsonSerializable(createToJson: false)
class CallParticipantDto {
  final String userId;
  @JsonKey(name: 'firstName')
  final String name;
  final dynamic image;

  CallParticipantDto({
    required this.userId,
    required this.name,
    this.image,
  });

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
    return CallUserEntity(
      userId: userId,
      userName: name,
      imageUrl: imageUrl,
    );
  }
}
