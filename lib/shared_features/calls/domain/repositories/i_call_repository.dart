import 'package:flutter/material.dart';
import 'package:muta_app/core/utils/timeof_day_extension.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/data/datasource/call_datasource.dart';
import 'package:muta_app/shared_features/calls/data/models/agora_token_response_dto.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_update.dart';
import 'package:muta_app/shared_features/calls/domain/entities/scheduled_call_entity.dart';
import 'package:muta_app/core/router/router.dart';

abstract interface class ICallRepository {
  Future<CallEntity> makeVoiceCall({
    required String receiverId,
    required String callerId,
  });
  Future<CallEntity> makeVideoCall({
    required String receiverId,
    required String callerId,
  });
  Future<dynamic> joinCall({required CallEntity call});
  Future<dynamic> updateCallStatus({
    required String channelId,
    required CallStatus callStatus,
  });

  Stream<CallUpdate> get onCallUpdate;

  Future<List<CallHistoryEntity>> getCallHistory();
  Future<List<CallHistoryEntity>> getMissedCalls({required CallType? callType});
  Future<bool> markCallsAsRead({String? callId});

  Future<dynamic> scheduleCall({
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    required String userId,
    required String coachId,
    String? description,
  });

  Future<List<ScheduledCallEntity>> getAllScheduledCalls();
  Future<dynamic> editScheduledCall({
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    required String callId,
    String? description,
  });

  Future<AgoraTokenResponseDto> getAgoraToken({required String callId});
}

class CallRepository implements ICallRepository {
  final CallDatasource callDatasource;

  CallRepository({required this.callDatasource});

  @override
  Future<dynamic> joinCall({required CallEntity call}) async {
    return await callDatasource.acceptCall(channelId: call.channelId);
  }

  @override
  Future<CallEntity> makeVideoCall({
    required String receiverId,
    required String callerId,
  }) async {
    final response = await callDatasource.initiateCall(
      callerId: callerId,
      receiverId: receiverId,
      callType: 'video',
    );
    return response.toCallEntity();
  }

  @override
  Future<CallEntity> makeVoiceCall({
    required String receiverId,
    required String callerId,
  }) async {
    final response = await callDatasource.initiateCall(
      callerId: callerId,
      receiverId: receiverId,
      callType: "audio",
    );
    return response.toCallEntity();
  }

  @override
  Future updateCallStatus({
    required String channelId,
    required CallStatus callStatus,
  }) async {
    await callDatasource.updateCallStatus(
      channelId: channelId,
      status: callStatus,
    );
  }

  @override
  Future<List<CallHistoryEntity>> getCallHistory() async {
    final response = await callDatasource.getCallHistory();
    return response.map((c) => c.toCallHistoryEntity()).toList();
  }

  @override
  Stream<CallUpdate> get onCallUpdate => callDatasource.onCallStatusUpdate;

  @override
  Future<List<CallHistoryEntity>> getMissedCalls({
    required CallType? callType,
  }) async {
    final response = await callDatasource.getMissedCalls(callType: callType);
    return response.map((call) => call.toCallHistoryEntity()).toList();
  }

  @override
  Future<bool> markCallsAsRead({String? callId}) async {
    await callDatasource.markCallNotificationAsRead(callId: callId);
    return true;
  }

  @override
  Future<dynamic> scheduleCall({
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    String? description,
    required String coachId,
    required String userId,
  }) async {
    return callDatasource.scheduleCall(
      description: description,
      callDate: callDate.toIso8601String(),
      startTime: startTime.formatTimeOfDay(
        AppRouter.rootNavigatorKey.currentContext!,
      ),
      endTime: endTime.formatTimeOfDay(
        AppRouter.rootNavigatorKey.currentContext!,
      ),
      userId: userId,
      coachId: coachId,
      callType: callType,
    );
  }

  @override
  Future<dynamic> editScheduledCall({
    required String callId,
    required DateTime callDate,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required CallType callType,
    String? description,
  }) {
    return callDatasource.updateScheduledCall(
      description: description,
      callId: callId,
      callDate: callDate.toIso8601String(),
      startTime: startTime.formatTimeOfDay(
        AppRouter.rootNavigatorKey.currentContext!,
      ),
      endTime: endTime.formatTimeOfDay(
        AppRouter.rootNavigatorKey.currentContext!,
      ),
      callType: callType,
    );
  }

  @override
  Future<List<ScheduledCallEntity>> getAllScheduledCalls() async {
    final response = await callDatasource.getAllScheduledCalls();
    return response.map((scheduledCall) => scheduledCall.toEntity()).toList();
  }

  @override
  Future<AgoraTokenResponseDto> getAgoraToken({required String callId}) async {
    return callDatasource.getAgoraToken(callId: callId);
  }
}
