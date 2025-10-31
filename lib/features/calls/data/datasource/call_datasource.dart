import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/data/datasource/call_endpoint.dart';
import 'package:muta_app/features/calls/data/dto/call_history_dto.dart';
import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_update.dart';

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

  // Future<dynamic> endCall({required String sessionId}) async {
  //   final data = {'sessionId': sessionId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.endCall,
  //     data: data,
  //   );
  //   return response;
  // }

  Future<dynamic> updateCallStatus({
    required String sessionId,
    required CallStatus status,
  }) async {
    final data = {
      'sessionId': sessionId,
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
    final query =
        callType != null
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

  // Future<dynamic> declineCall({required String sessionId}) async {
  //   final data = {'sessionId': sessionId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.declineCall,
  //     data: data,
  //   );
  //   return response;
  // }

  // Future<dynamic> missCall({required String sessionId}) async {
  //   final data = {'sessionId': sessionId};
  //   final response = await appClient.post(
  //     path: CallEndpoint.missCall,
  //     data: data,
  //   );
  //   return response;
  // }

  Future<dynamic> acceptCall({required String sessionId}) async {
    final data = {'sessionId': sessionId};
    final response = await appClient.post(
      path: CallEndpoint.acceptCall,
      data: data,
    );
    return response;
  }
}
