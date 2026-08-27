// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_performance_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CoachPerformanceEntity _$CoachPerformanceEntityFromJson(
  Map<String, dynamic> json,
) => _CoachPerformanceEntity(
  thisWeek: Map<String, num>.from(json['thisWeek'] as Map),
  lastWeek: Map<String, num>.from(json['lastWeek'] as Map),
);

Map<String, dynamic> _$CoachPerformanceEntityToJson(
  _CoachPerformanceEntity instance,
) => <String, dynamic>{
  'thisWeek': instance.thisWeek,
  'lastWeek': instance.lastWeek,
};
