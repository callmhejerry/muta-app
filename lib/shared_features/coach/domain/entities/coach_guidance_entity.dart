import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_guidance_entity.freezed.dart';
part 'coach_guidance_entity.g.dart';

enum CoachGuidanceStatus { sending, sent, failed, pending, seen, done }

@freezed
abstract class CoachGuidanceEntity with _$CoachGuidanceEntity {
  const factory CoachGuidanceEntity({
    required String id,
    required String text,
    required CoachGuidanceStatus status,
    required DateTime createdAt,
    String? previousAction,
  }) = _CoachGuidanceEntity;

  factory CoachGuidanceEntity.fromJson(Map<String, dynamic> json) => _$CoachGuidanceEntityFromJson(json);
}
