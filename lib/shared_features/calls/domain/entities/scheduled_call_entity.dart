import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';

part 'scheduled_call_entity.freezed.dart';
part 'scheduled_call_entity.g.dart';

@freezed
abstract class ScheduledCallEntity with _$ScheduledCallEntity {
  const factory ScheduledCallEntity({
    required DateTime callDate,
    required String startTime,
    required String endTime,
    required String description,
    required CallEntity callDetails,
  }) = _ScheduledCallEntity;

  factory ScheduledCallEntity.fromJson(Map<String, dynamic> json) =>
      _$ScheduledCallEntityFromJson(json);
}
