import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/shared_features/coach/domain/entities/today_activity_entity.dart';

part 'engagement_response_dto.freezed.dart';
part 'engagement_response_dto.g.dart';

@Freezed(toJson: false)
abstract class EngagementResponseDto with _$EngagementResponseDto {
  const EngagementResponseDto._();

  const factory EngagementResponseDto({
    required int engagementsCountCalls,
    required int engagementsCountChats,
    required int unreadCount,
    required int totalNewChats,
  }) = _EngagementResponseDto;

  factory EngagementResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EngagementResponseDtoFromJson(json);

  TodaysActivityEntity toTodaysActivity() {
    return TodaysActivityEntity(
      calls: engagementsCountCalls,
      chats: engagementsCountChats,
      newChats: totalNewChats,
      unreadMessages: unreadCount,
    );
  }
}
