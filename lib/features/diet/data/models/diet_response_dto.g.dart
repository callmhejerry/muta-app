// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diet_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DietResponseDto _$DietResponseDtoFromJson(Map<String, dynamic> json) =>
    _DietResponseDto(
      id: json['_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      image: json['image'] == null
          ? null
          : ImageDto.fromJson(json['image'] as Map<String, dynamic>),
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      duration: (json['durationInDays'] as num?)?.toInt() ?? 0,
      category: DietResponseDto._categoryFromJson(json['category']),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          [],
      dailyMealBreakdown:
          (json['dietRounds'] as List<dynamic>?)
              ?.map(
                (e) =>
                    DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
      totalRatings: json['totalRatings'] ?? 0,
      totalUsers: json['numberOfUsers'] ?? 0,
      v: json['__v'],
    );

_ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) => _ImageDto(
  imageUrl: json['imageUrl'] as String? ?? '',
  publicId: json['publicId'] as String? ?? '',
);

_MealPlanResponseDto _$MealPlanResponseDtoFromJson(Map<String, dynamic> json) =>
    _MealPlanResponseDto(
      mealTitle: json['mealTitle'] as String? ?? '',
      mealType: json['mealType'] as String? ?? '',
      status: json['status'] as String? ?? '',
      crabs: (json['carbs'] as num?)?.toInt() ?? 0,
      protein: (json['protein'] as num?)?.toInt() ?? 0,
      fats: (json['fats'] as num?)?.toInt() ?? 0,
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      recommendedTime: json['recommendedTime'] as String? ?? '',
      missedBy: json['missedBy'] as String? ?? '',
      id: json['_id'] as String? ?? '',
    );

_DailyMealBreakdownDto _$DailyMealBreakdownDtoFromJson(
  Map<String, dynamic> json,
) => _DailyMealBreakdownDto(
  id: json['_id'] as String? ?? '',
  dayLabel: json['dayLabel'] as String? ?? '',
  date: json['dayDate'] == null
      ? null
      : DateTime.parse(json['dayDate'] as String),
  meals:
      (json['meals'] as List<dynamic>?)
          ?.map((e) => MealPlanResponseDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);
