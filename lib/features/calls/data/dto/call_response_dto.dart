import 'dart:convert';

import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

class CallResponseDto {
  final String? token;
  final String callId;
  final String channelId;
  final int agoraUid;
  final CallParticipantDto caller;
  final CallParticipantDto receiver;
  final String callType;
  final String callStatus;
  final String? jwtToken;

  CallResponseDto({
    this.token,
    required this.callId,
    required this.agoraUid,
    required this.channelId,
    required this.caller,
    required this.receiver,
    required this.jwtToken,
    required this.callType,
    required this.callStatus,
  });

  factory CallResponseDto.fromJson(Map<String, dynamic> json) {
    return CallResponseDto(
      token: json['token'],
      jwtToken: json['jwtToken'],
      callId: json['callId'] ?? json['_id'],
      agoraUid:
          json['agoraUid'] is String
              ? int.parse(json['agoraUid'])
              : json['agoraUid'],
      channelId: json['channelId'],
      caller:
          json['caller'] is String
              ? CallParticipantDto.fromJson(jsonDecode(json['caller']))
              : CallParticipantDto.fromJson(json['caller']),
      receiver:
          json['receiver'] is String
              ? CallParticipantDto.fromJson(jsonDecode(json['receiver']))
              : CallParticipantDto.fromJson(json['receiver']),
      callType: json['callType'],
      callStatus: json['callStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'jwtToken': jwtToken,
      'callId': callId,
      'agoraUid': agoraUid,
      'channelId': channelId,
      'caller': caller.toJson(),
      'receiver': receiver.toJson(),
      'callType': callType,
      'callStatus': callStatus,
    };
  }

  CallEntity toCallEntity() {
    return CallEntity(
      token: token,
      agoraUid: agoraUid,
      callId: callId,
      channelId: channelId,
      callInitiator: caller.toCallUserEntity(),
      callRecipient: receiver.toCallUserEntity(),
      callType: CallType.values.byName(callType),
      callStatus: CallStatus.values.byName(callStatus),
    );
  }
}

class CallParticipantDto {
  final String userId;
  final String name;
  final String? image;
  // final int? agoraUid;

  CallParticipantDto({
    required this.userId,
    required this.name,
    this.image,
    // required this.agoraUid,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'firstName': name,
      'image': {'imageUrl': image},
    };
  }

  factory CallParticipantDto.fromJson(Map<String, dynamic> json) {
    return CallParticipantDto(
      userId: json['userId'],
      name: json['firstName'],
      image: json['image']['imageUrl'],
      // agoraUid: json['agoraUid'],
    );
  }

  CallUserEntity toCallUserEntity() {
    return CallUserEntity(
      userId: userId,
      userName: name,
      imageUrl: image,
      // agoraUid: agoraUid,
    );
  }
}
