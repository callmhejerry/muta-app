import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

enum CallStatus { incoming, outgoing, missed }

class CallEntity {
  final String callId;
  final String channelId;
  final String token;
  final CallUserEntity callInitiator;
  final CallUserEntity callRecipient;
  final CallType callType;
  final CallStatus callStatus;

  CallEntity({
    required this.channelId,
    required this.token,
    required this.callId,
    required this.callInitiator,
    required this.callRecipient,
    required this.callType,
    required this.callStatus,
  });
}
