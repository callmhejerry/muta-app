// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engagement_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EngagementResponseDto _$EngagementResponseDtoFromJson(
  Map<String, dynamic> json,
) => EngagementResponseDto(
  engagementsCountCalls: (json['engagementsCountCalls'] as num).toInt(),
  engagementsCountChats: (json['engagementsCountChats'] as num).toInt(),
  unreadCount: (json['unreadCount'] as num).toInt(),
  totalNewChats: (json['totalNewChats'] as num).toInt(),
);
