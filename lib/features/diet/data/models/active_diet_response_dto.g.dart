// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_diet_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveDietResponseDto _$ActiveDietResponseDtoFromJson(
  Map<String, dynamic> json,
) => ActiveDietResponseDto(
  dailyMealBreakdownDto:
      (json['dailyMealBreakdown'] as List<dynamic>?)
          ?.map(
            (e) => DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  endDate: DateTime.parse(json['endDate'] as String),
  id: json['_id'] as String,
  progress: (json['progress'] as num?)?.toInt() ?? 0,
  startDate: DateTime.parse(json['startDate'] as String),
  status: json['status'] as String? ?? '',
  daysCompleted: (json['daysCompleted'] as num?)?.toInt() ?? 0,
  totalRating: (json['numberOfRatings'] as num?)?.toInt() ?? 0,
  totalUsers: (json['usersOnDietCount'] as num?)?.toInt() ?? 0,
  dietPlanEntity: DietResponseDto.fromJson(
    json['dietId'] as Map<String, dynamic>,
  ),
);
