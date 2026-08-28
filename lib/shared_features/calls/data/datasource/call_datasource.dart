import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/data/datasource/call_endpoint.dart';
import 'package:muta_app/shared_features/calls/data/models/agora_token_response_dto.dart';
import 'package:muta_app/shared_features/calls/data/models/call_history_dto.dart';
import 'package:muta_app/shared_features/calls/data/models/call_response_dto.dart';
import 'package:muta_app/shared_features/calls/data/models/scheduled_call_dto.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_update.dart';

class CallDatasource {
  final AppClient appClient;
  final WebSocketClient webSocketClient;
  CallDatasource({required this.appClient, required this.webSocketClient});

  Stream<CallUpdate> get onCallStatusUpdate => webSocketClient.callUpdateStatus;

  Future<CallResponseDto> initiateCall({
    required String callerId,
    required String receiverId,
    required String callType,
  }) async {
    final data = {
      'callerId': callerId,
      'receiverId': receiverId,
      'callType': callType,
    };

    final response = await appClient.post(
      path: CallEndpoint.initiateCall,
      data: data,
    );

    return CallResponseDto.fromJson(response['data']['message']);
  }

  Future<dynamic> markCallNotificationAsRead({String? callId}) async {
    final query = callId != null ? {'callId': callId} : null;
    final response = await appClient.put(
      path: CallEndpoint.markCallsAsRead,
      queryParameters: query,
    );

    return response;
  }

  // Future<dynamic> endCall({required String channelId}) async {
  //   final data = {'channelId': channelId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.endCall,
  //     data: data,
  //   );
  //   return response;
  // }

  Future<dynamic> updateCallStatus({
    required String channelId,
    required CallStatus status,
  }) async {
    final data = {
      'channelId': channelId,
      'status': switch (status) {
        CallStatus.answered => "answered",
        CallStatus.ringing => "ringing",
        CallStatus.rejected => "rejected",
        CallStatus.missed => 'missed',
        CallStatus.ended => 'ended',
        _ => "answered",
      },
    };
    final response = await appClient.post(
      path: CallEndpoint.updateCallStatus,
      data: data,
    );
    return response;
  }

  Future<List<CallHistoryDto>> getCallHistory() async {
    final response = await appClient.get(path: CallEndpoint.getCallHistory);
    return CallHistoryDto.listFromJson(response['data']['message']);
  }

  Future<List<CallHistoryDto>> getMissedCalls({
    required CallType? callType,
  }) async {
    final query = callType != null
        ? {
            'callType': switch (callType) {
              CallType.audio => "audio",
              CallType.video => "video",
              _ => "",
            },
          }
        : null;
    final response = await appClient.get(
      path: CallEndpoint.missedCalls,
      queryParameters: query,
    );
    return CallHistoryDto.listFromJson(response['data']['message']);
  }

  Future<dynamic> markCallsAsRead() async {}

  // Future<dynamic> declineCall({required String channelId}) async {
  //   final data = {'channelId': channelId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.declineCall,
  //     data: data,
  //   );
  //   return response;
  // }

  // Future<dynamic> missCall({required String channelId}) async {
  //   final data = {'channelId': channelId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.missCall,
  //     data: data,
  //   );
  //   return response;
  // }

  Future<dynamic> acceptCall({required String channelId}) async {
    final data = {'channelId': channelId};
    final response = await appClient.post(
      path: CallEndpoint.acceptCall,
      data: data,
    );
    return response;
  }

  Future<dynamic> scheduleCall({
    required String callDate,
    required String startTime,
    required String endTime,
    required String userId,
    required String coachId,
    required CallType callType,
    String? description,
  }) async {
    final data = {
      if (description != null) 'description': description,
      'callDate': callDate,
      'startTime': startTime,
      'endTime': endTime,
      'userId': userId,
      'coachId': coachId,
      'callType': switch (callType) {
        .audio => "audio",
        .video => "video",
        _ => "audio",
      },
    };
    final response = await appClient.post(
      path: CallEndpoint.scheduleCall,
      data: data,
    );

    return response;
  }

  Future<List<ScheduledCallDto>> getAllScheduledCalls() async {
    final response = await appClient.get(
      path: CallEndpoint.getAllScheduledCalls,
    );
    return ScheduledCallDto.fromlist(response['data']['message']);
  }

  Future<ScheduledCallDto> getScheduleCallById({required String callId}) async {
    final response = await appClient.get(
      path: CallEndpoint.getScheduledCallById(callId),
    );

    return ScheduledCallDto.fromJson(response);
  }

  Future<ScheduledCallDto> deleteScheduleCallById({
    required String callId,
  }) async {
    final response = await appClient.delete(
      path: CallEndpoint.deleteScheduledCall(callId),
    );

    return ScheduledCallDto.fromJson(response);
  }

  Future<ScheduledCallDto> updateScheduledCall({
    required String callId,
    String? callDate,
    String? startTime,
    String? endTime,
    CallType? callType,
    String? description,
  }) async {
    final data = {
      if (description != null) 'description': description,
      if (callDate != null) 'callDate': callDate,
      if (startTime != null) 'startTime': startTime,
      if (endTime != null) 'endTime': endTime,
      'callType': switch (callType) {
        .audio => "audio",
        .video => "video",
        _ => "audio",
      },
    };

    final response = await appClient.put(
      path: CallEndpoint.updateScheduledCall(callId),
      data: data,
    );

    return ScheduledCallDto.fromJson(response);
  }

  Future<AgoraTokenResponseDto> getAgoraToken({required String callId}) async {
    final response = await appClient.post(
      path: CallEndpoint.getAgoraToken,
      data: {'callId': callId},
    );

    return AgoraTokenResponseDto.fromJson(response['data']['message']);
  }
}
