import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';

part 'call_update.freezed.dart';
part 'call_update.g.dart';

@freezed
abstract class CallUpdate with _$CallUpdate {
  const factory CallUpdate({
    required String callId,
    required CallStatus callStatus,
  }) = _CallUpdate;

  factory CallUpdate.fromJson(Map<String, dynamic> json) =>
      _$CallUpdateFromJson(json);
}
