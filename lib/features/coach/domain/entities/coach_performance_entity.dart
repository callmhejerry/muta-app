import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_performance_entity.freezed.dart';
part 'coach_performance_entity.g.dart';

@freezed
abstract class CoachPerformanceEntity with _$CoachPerformanceEntity {
  const factory CoachPerformanceEntity({
    required Map<String, num> thisWeek,
    required Map<String, num> lastWeek,
  }) = _CoachPerformanceEntity;

  factory CoachPerformanceEntity.fromJson(Map<String, dynamic> json) => _$CoachPerformanceEntityFromJson(json);
}
