import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/coach/domain/entities/today_activity_entity.dart';

part 'engagement_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class EngagementResponseDto {
  final int engagementsCountCalls;
  final int engagementsCountChats;
  final int unreadCount;
  final int totalNewChats;

  EngagementResponseDto({
    required this.engagementsCountCalls,
    required this.engagementsCountChats,
    required this.unreadCount,
    required this.totalNewChats,
  });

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
