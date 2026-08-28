import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';

part 'call_history_entity.freezed.dart';
part 'call_history_entity.g.dart';

@freezed
abstract class CallHistoryEntity with _$CallHistoryEntity {
  const factory CallHistoryEntity({
    required String callId,
    required String channelId,
    required CallStatus callStatus,
    required CallUserEntity caller,
    required CallUserEntity receiver,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startTime,
    DateTime? endTime,
    required CallType callType,
    required bool hasRead,
  }) = _CallHistoryEntity;

  factory CallHistoryEntity.fromJson(Map<String, dynamic> json) =>
      _$CallHistoryEntityFromJson(json);
}
