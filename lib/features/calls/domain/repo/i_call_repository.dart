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
  Future<CallEntity> joinCall({required CallEntity call});
  Future<dynamic> missCall({required CallEntity call});
}

class CallRepository implements ICallRepository {
  final CallDatasource callDatasource;

  CallRepository({required this.callDatasource});
  @override
  Future declineCall({required CallEntity call}) {
    // TODO: implement declineCall
    throw UnimplementedError();
  }

  @override
  Future endCall({required CallEntity call}) {
    // TODO: implement endCall
    throw UnimplementedError();
  }

  @override
  Future<CallEntity> joinCall({required CallEntity call}) {
    // TODO: implement joinCall
    throw UnimplementedError();
  }

  @override
  Future<CallEntity> makeVideoCall({
    required String receiverId,
    required String callerId,
  }) async {
    return await callDatasource.initiateCall(
      callerId: callerId,
      receiverId: receiverId,
      callType: 'video',
    );
  }

  @override
  Future<CallEntity> makeVoiceCall({
    required String receiverId,
    required String callerId,
  }) async {
    return await callDatasource.initiateCall(
      callerId: callerId,
      receiverId: receiverId,
      callType: "audio",
    );
  }

  @override
  Future missCall({required CallEntity call}) {
    // TODO: implement missCall
    throw UnimplementedError();
  }
}
