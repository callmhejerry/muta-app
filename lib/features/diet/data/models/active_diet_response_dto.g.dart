// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_diet_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveDietResponseDto _$ActiveDietResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ActiveDietResponseDto(
  id: json['_id'] as String,
  progress: (json['progress'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  dailyMealBreakdownDto:
      (json['dailyMealBreakdown'] as List<dynamic>?)
          ?.map(
            (e) => DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  dietPlanEntity: DietResponseDto.fromJson(
    json['dietId'] as Map<String, dynamic>,
  ),
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  daysCompleted: (json['daysCompleted'] as num?)?.toInt() ?? 0,
  totalUsers: (json['usersOnDietCount'] as num?)?.toInt() ?? 0,
  totalRating: (json['numberOfRatings'] as num?)?.toInt() ?? 0,
);
