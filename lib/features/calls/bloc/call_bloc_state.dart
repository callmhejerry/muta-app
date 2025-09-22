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

enum CallType { video, voice, unknown }

class CallBlocState {
  final CallState callState;
  final CallType callType;
  final CallUserEntity? callRecipient;
  final CallEntity? call;
  final bool isMuted;
  final bool isSpeakerOn;

  CallBlocState({
    required this.callState,
    required this.callType,
    required this.call,
    required this.callRecipient,
    required this.isMuted,
    required this.isSpeakerOn,
  });

  CallBlocState copyWith({
    CallState? callState,
    CallType? callType,
    bool? isMuted,
    bool? isSpeakerOn,
    CallUserEntity? callRecipient,
    CallEntity? call,
  }) {
    return CallBlocState(
      callState: callState ?? this.callState,
      callType: callType ?? this.callType,
      call: call ?? this.call,
      callRecipient: callRecipient ?? this.callRecipient,
      isMuted: isMuted ?? this.isMuted,
      isSpeakerOn: isSpeakerOn ?? this.isSpeakerOn,
    );
  }
}
