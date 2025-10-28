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
  final bool hasRead;

  CallHistoryEntity({
    required this.callId,
    required this.hasRead,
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

  Map<String, dynamic> toJson() {
    return {
      'callId': callId,
      'channelId': channelId,
      'callStatus': callStatus.name,
      'caller': caller.toJson(),
      'receiver': receiver.toJson(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'startTime': startTime?.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'callType': callType.name,
      'hasRead': hasRead,
    };
  }

  factory CallHistoryEntity.fromJson(Map<String, dynamic> json) {
    return CallHistoryEntity(
      hasRead: json['hasRead'],
      callId: json['callId'],
      callStatus: CallStatus.values.byName(json['callStatus']),
      caller: CallUserEntity.fromJson(json['caller']),
      channelId: json['channelId'],
      createdAt:
          json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])
              : null,
      receiver: CallUserEntity.fromJson(json['receiver']),
      updatedAt:
          json['updatedAt'] != null
              ? DateTime.tryParse(json['updatedAt'])
              : null,
      endTime:
          json['endTime'] != null ? DateTime.tryParse(json['endTime']) : null,
      startTime:
          json['startTime'] != null
              ? DateTime.tryParse(json['startTime'])
              : null,
      callType: CallType.values.byName(json['callType']),
    );
  }
}
