import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

enum CallStatus {
  incoming,
  outgoing,
  missed,
  rejected,
  ringing,
  answered,
  ended,
  scheduled,
}

class CallEntity {
  final String callId;
  final String channelId;
  final String? token;
  final int? agoraUid;
  final CallUserEntity callInitiator;
  final CallUserEntity callRecipient;
  final CallType callType;
  final CallStatus callStatus;

  CallEntity({
    required this.channelId,
    required this.token,
    required this.callId,
    required this.callInitiator,
    required this.agoraUid,
    required this.callRecipient,
    required this.callType,
    required this.callStatus,
  });

  Map<String, dynamic> toJson() {
    return {
      'callId': callId,
      'channelId': channelId,
      'token': token,
      'callInitiator': callInitiator.toJson(),
      'callRecipient': callRecipient.toJson(),
      'callType': callType.name,
      'agoraUid': agoraUid,
      'callStatus': callStatus.name,
    };
  }

  static CallEntity fromJson(Map json) {
    return CallEntity(
      channelId: json['channelId'],
      agoraUid: json['agoraUid'],
      token: json['token'],
      callId: json['callId'],
      callInitiator: CallUserEntity.fromJson(
        Map<String, dynamic>.from(json['callInitiator']),
      ),
      callRecipient: CallUserEntity.fromJson(
        Map<String, dynamic>.from(json['callRecipient']),
      ),
      callType: CallType.values.byName(json['callType']),
      callStatus: CallStatus.values.byName(json['callStatus']),
    );
  }
}
