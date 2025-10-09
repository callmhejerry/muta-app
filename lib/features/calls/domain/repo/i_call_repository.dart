import 'package:muta_app/features/calls/domain/entity/call_entity.dart';

abstract interface class ICallRepository {
  Future<CallEntity> makeVoiceCall();
  Future<CallEntity> makeVideoCall();
  Future<dynamic> endCall({required CallEntity call});
  Future<dynamic> declineCall({required CallEntity call});
  Future<CallEntity> joinCall({required CallEntity call});
  Future<dynamic> missCall({required CallEntity call});
}
