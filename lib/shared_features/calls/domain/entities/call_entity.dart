import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';

part 'call_entity.freezed.dart';
part 'call_entity.g.dart';

enum CallStatus {
  incoming,
  outgoing,
  missed,
  rejected,
  ringing,
  answered,
  ended,
  scheduled,
}

@freezed
abstract class CallEntity with _$CallEntity {
  const factory CallEntity({
    required String callId,
    required String channelId,
    String? token,
    int? agoraUid,
    required CallUserEntity callInitiator,
    required CallUserEntity callRecipient,
    required CallType callType,
    required CallStatus callStatus,
  }) = _CallEntity;

  factory CallEntity.fromJson(Map<String, dynamic> json) =>
      _$CallEntityFromJson(json);
}
