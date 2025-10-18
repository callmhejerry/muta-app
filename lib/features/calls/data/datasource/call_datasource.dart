import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/calls/data/datasource/call_endpoint.dart';

class CallDatasource {
  final AppClient appClient;
  CallDatasource({required this.appClient});

  Future<dynamic> initiateCall({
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

    return response;
  }
}
