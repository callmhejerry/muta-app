import 'package:flutter/material.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';

class CallBlocState {
  final Widget? remoteVideoWidget;
  final Widget? localVideoWidget;
  final CallState callState;
  final CallEntity? call;
  final CallUserEntity? callRecipient;
  final CallType? callType;
  final bool isMuted;
  final bool isSpeakerOn;

  CallBlocState({
    required this.remoteVideoWidget,
    required this.callRecipient,
    required this.callState,
    required this.localVideoWidget,
    required this.isMuted,
    required this.call,
    required this.isSpeakerOn,
    required this.callType,
  });

  CallBlocState copyWith({
    Widget? remoteVideoWidget,
    Widget? localVideoWidget,
    CallState? callState,
    CallUserEntity? callRecipient,
    CallType? callType,
    bool? isMuted,
    CallEntity? call,
    bool? isSpeakerOn,
  }) {
    return CallBlocState(
      call: call ?? this.call,
      remoteVideoWidget: remoteVideoWidget ?? this.remoteVideoWidget,
      callRecipient: callRecipient ?? this.callRecipient,
      callState: callState ?? this.callState,
      localVideoWidget: localVideoWidget ?? this.localVideoWidget,
      isMuted: isMuted ?? this.isMuted,
      isSpeakerOn: isSpeakerOn ?? this.isSpeakerOn,
      callType: callType ?? this.callType,
    );
  }
}

enum CallType { audio, video, unknown }

enum CallState {
  callFailed,
  callEnded,
  missed,
  connected,
  unknown,
  reconnecting,
  calling,
  joining,
  ringing,
  declined,
}
