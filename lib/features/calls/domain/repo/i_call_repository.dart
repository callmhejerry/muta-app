import 'package:muta_app/features/calls/data/datasource/call_datasource.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';

abstract interface class ICallRepository {
  Future<CallEntity> makeVoiceCall({
    required String receiverId,
    required String callerId,
  });
  Future<CallEntity> makeVideoCall({
    required String receiverId,
    required String callerId,
  });
  Future<dynamic> endCall({required CallEntity call});
  Future<dynamic> declineCall({required CallEntity call});
  Future<dynamic> joinCall({required CallEntity call});
  Future<dynamic> missCall({required CallEntity call});
}

class CallRepository implements ICallRepository {
  final CallDatasource callDatasource;

  CallRepository({required this.callDatasource});
  @override
  Future declineCall({required CallEntity call}) async {
    return await callDatasource.declineCall(sessionId: call.channelId);
  }

  @override
  Future endCall({required CallEntity call}) async {
    return await callDatasource.endCall(sessionId: call.channelId);
  }

  @override
  Future<dynamic> joinCall({required CallEntity call}) async {
    return await callDatasource.acceptCall(sessionId: call.channelId);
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
  Future missCall({required CallEntity call}) async {
    return await callDatasource.missCall(sessionId: call.channelId);
  }
}
