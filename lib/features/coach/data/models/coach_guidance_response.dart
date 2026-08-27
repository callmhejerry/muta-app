import 'package:json_annotation/json_annotation.dart';

part 'coach_guidance_response.g.dart';

@JsonSerializable(createToJson: false)
class CoachGuidanceResponse {
  @JsonKey(name: '_id')
  final String id;
  final String text;
  final String createdAt;
  final String updatedAt;
  final String status;

  CoachGuidanceResponse({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  factory CoachGuidanceResponse.fromJson(Map<String, dynamic> json) => _$CoachGuidanceResponseFromJson(json);

  static List<CoachGuidanceResponse> fromList(List guidance) {
    return guidance.map((g) => CoachGuidanceResponse.fromJson(g as Map<String, dynamic>)).toList();
  }
}
