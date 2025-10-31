import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_history_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';

class CallHistoryDto {
  final String callId;
  final CallUserDto caller;
  final CallUserDto receiver;
  final String callType;
  final String status;
  final DateTime? startTime;
  final DateTime? endTime;
  final String sessionId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isRead;

  CallHistoryDto({
    required this.callId,
    required this.callType,
    required this.caller,
    required this.createdAt,
    required this.endTime,
    required this.receiver,
    required this.sessionId,
    required this.startTime,
    required this.status,
    required this.updatedAt,
    required this.isRead,
  });

  factory CallHistoryDto.fromJson(Map<String, dynamic> json) {
    return CallHistoryDto(
      isRead: json['isRead'],
      callId: json['_id'],
      callType: json['callType'],
      caller: CallUserDto.fromJson(json['callerId']),
      createdAt:
          json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])?.toLocal()
              : null,
      endTime:
          json['endTime'] != null
              ? DateTime.tryParse(json['endTime'])?.toLocal()
              : null,
      receiver: CallUserDto.fromJson(json['receiverId']),
      sessionId: json['sessionId'],
      startTime:
          json['startTime'] != null
              ? DateTime.tryParse(json['startTime'])?.toLocal()
              : null,
      status: json['status'],
      updatedAt:
          json['updatedAt'] != null
              ? DateTime.tryParse(json['updatedAt'])?.toLocal()
              : null,
    );
  }

  static List<CallHistoryDto> listFromJson(List callHistory) {
    return callHistory.map((ch) => CallHistoryDto.fromJson(ch)).toList();
  }

  CallHistoryEntity toCallHistoryEntity() {
    return CallHistoryEntity(
      hasRead: isRead,
      callType: CallType.values.byName(callType),
      callId: callId,
      callStatus: CallStatus.values.byName(status),
      caller: caller.toCallUserEntity(),
      channelId: sessionId,
      createdAt: createdAt,
      receiver: receiver.toCallUserEntity(),
      updatedAt: updatedAt,
      endTime: endTime,
      startTime: startTime,
    );
  }
}

class CallUserDto {
  final String id;
  final String firstName;
  final String lastName;
  final String? imageUrl;

  CallUserDto({
    required this.firstName,
    required this.id,
    required this.imageUrl,
    required this.lastName,
  });

  factory CallUserDto.fromJson(Map<String, dynamic> json) {
    return CallUserDto(
      firstName: json['firstName'] ?? "",
      id: json['_id'],
      imageUrl: json['image']['imageUrl'],
      lastName: json['lastName'] ?? '',
    );
  }

  CallUserEntity toCallUserEntity() {
    return CallUserEntity(
      userId: id,
      userName: "$firstName $lastName",
      imageUrl: imageUrl,
    );
  }
}
