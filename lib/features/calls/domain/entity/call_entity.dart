import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

enum CallStatus { incoming, outgoing, missed }

class CallEntity {
  final String callId;
  CallUserEntity callInitiator;
  CallUserEntity callRecipient;
  CallType callType;
  CallStatus callStatus;

  CallEntity({
    required this.callId,
    required this.callInitiator,
    required this.callRecipient,
    required this.callType,
    required this.callStatus,
  });
}
