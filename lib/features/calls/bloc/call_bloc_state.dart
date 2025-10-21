import 'package:flutter/material.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

enum CallState {
  calling,
  ringing,
  connected,
  callFailed,
  callEnded,
  unknown,
  joining,
}

enum CallType { video, audio, unknown }

class CallBlocState {
  final CallState callState;
  final CallType callType;
  final CallUserEntity? callRecipient;
  final int? localAgoraUserId;
  final CallEntity? call;
  final Widget? localVideoWidget;
  final Widget? remoteVideoWidget;
  final bool isMuted;
  final bool isSpeakerOn;

  CallBlocState({
    required this.callState,
    required this.callType,
    required this.call,
    required this.callRecipient,
    required this.isMuted,
    required this.isSpeakerOn,
    required this.localAgoraUserId,
    required this.localVideoWidget,
    required this.remoteVideoWidget,
  });

  CallBlocState copyWith({
    CallState? callState,
    CallType? callType,
    bool? isMuted,
    bool? isSpeakerOn,
    CallUserEntity? callRecipient,
    CallEntity? call,
    int? localAgoraUserId,
    Widget? localVideoWidget,
    Widget? remoteVideoWidget,
  }) {
    return CallBlocState(
      localAgoraUserId: localAgoraUserId ?? this.localAgoraUserId,
      callState: callState ?? this.callState,
      callType: callType ?? this.callType,
      call: call ?? this.call,
      callRecipient: callRecipient ?? this.callRecipient,
      isMuted: isMuted ?? this.isMuted,
      isSpeakerOn: isSpeakerOn ?? this.isSpeakerOn,
      localVideoWidget: localVideoWidget ?? this.localVideoWidget,
      remoteVideoWidget: remoteVideoWidget ?? this.remoteVideoWidget,
    );
  }
}
