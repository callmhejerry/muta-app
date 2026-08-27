import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_guidance_response.freezed.dart';
part 'coach_guidance_response.g.dart';

@Freezed(toJson: false)
abstract class CoachGuidanceResponse with _$CoachGuidanceResponse {
  const CoachGuidanceResponse._();

  const factory CoachGuidanceResponse({
    @JsonKey(name: '_id') required String id,
    required String text,
    required String createdAt,
    required String updatedAt,
    required String status,
  }) = _CoachGuidanceResponse;

  factory CoachGuidanceResponse.fromJson(Map<String, dynamic> json) => _$CoachGuidanceResponseFromJson(json);

  static List<CoachGuidanceResponse> fromList(List guidance) {
    return guidance.map((g) => CoachGuidanceResponse.fromJson(g as Map<String, dynamic>)).toList();
  }
}
