import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/calls/data/datasource/call_endpoint.dart';
import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';

class CallDatasource {
  final AppClient appClient;
  CallDatasource({required this.appClient});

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

  Future<dynamic> endCall({required String sessionId}) async {
    final data = {'sessionId': sessionId};
    final response = await appClient.post(
      path: CallEndpoint.endCall,
      data: data,
    );
    return response;
  }

  Future<dynamic> declineCall({required String sessionId}) async {
    final data = {'sessionId': sessionId};
    final response = await appClient.post(
      path: CallEndpoint.declineCall,
      data: data,
    );
    return response;
  }

  Future<dynamic> missCall({required String sessionId}) async {
    final data = {'sessionId': sessionId};
    final response = await appClient.post(
      path: CallEndpoint.missCall,
      data: data,
    );
    return response;
  }

  Future<dynamic> acceptCall({required String sessionId}) async {
    final data = {'sessionId': sessionId};
    final response = await appClient.post(
      path: CallEndpoint.acceptCall,
      data: data,
    );
    return response;
  }
}
