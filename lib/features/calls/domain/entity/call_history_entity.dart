import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

class CallHistoryEntity {
  final String callId;
  final String channelId;
  final CallStatus callStatus;
  final CallUserEntity caller;
  final CallUserEntity receiver;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? startTime;
  final DateTime? endTime;
  final CallType callType;

  CallHistoryEntity({
    required this.callId,
    required this.callStatus,
    required this.caller,
    required this.channelId,
    required this.createdAt,
    required this.receiver,
    required this.updatedAt,
    required this.endTime,
    required this.startTime,
    required this.callType,
  });
}
