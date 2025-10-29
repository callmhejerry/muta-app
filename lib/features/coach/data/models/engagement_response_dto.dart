import 'package:muta_app/features/coach/domain/entity/today_activity_entity.dart';

class EngagementResponseDto {
  final int engagementsCountCalls;
  final int engagementsCountChats;
  final int unreadCount;
  final int totalNewChats;

  EngagementResponseDto({
    required this.engagementsCountCalls,
    required this.totalNewChats,
    required this.engagementsCountChats,
    required this.unreadCount,
  });

  factory EngagementResponseDto.fromJson(Map<String, dynamic> json) {
    return EngagementResponseDto(
      engagementsCountCalls: json['engagementsCountCalls'],
      totalNewChats: json['totalNewChats'],
      unreadCount: json['unreadCount'],
      engagementsCountChats: json['engagementsCountChats'],
    );
  }

  TodaysActivityEntity toTodaysActivity() {
    return TodaysActivityEntity(
      calls: engagementsCountCalls,
      chats: engagementsCountChats,
      newChats: totalNewChats,
      unreadMessages: unreadCount,
    );
  }
}
