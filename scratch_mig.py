import os

files = {
    "lib/features/coach/data/models/coach_guidance_response.dart": """import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_guidance_response.freezed.dart';
part 'coach_guidance_response.g.dart';

@Freezed(toJson: false)
class CoachGuidanceResponse with _$CoachGuidanceResponse {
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
""",
    "lib/features/coach/data/models/engagement_response_dto.dart": """import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/features/coach/domain/entities/today_activity_entity.dart';

part 'engagement_response_dto.freezed.dart';
part 'engagement_response_dto.g.dart';

@Freezed(toJson: false)
class EngagementResponseDto with _$EngagementResponseDto {
  const EngagementResponseDto._();

  const factory EngagementResponseDto({
    required int engagementsCountCalls,
    required int engagementsCountChats,
    required int unreadCount,
    required int totalNewChats,
  }) = _EngagementResponseDto;

  factory EngagementResponseDto.fromJson(Map<String, dynamic> json) => _$EngagementResponseDtoFromJson(json);

  TodaysActivityEntity toTodaysActivity() {
    return TodaysActivityEntity(
      calls: engagementsCountCalls,
      chats: engagementsCountChats,
      newChats: totalNewChats,
      unreadMessages: unreadCount,
    );
  }
}
"""
}

for path, content in files.items():
    with open(path, 'w') as f:
        f.write(content)

print("Migrated coach DTOs.")
