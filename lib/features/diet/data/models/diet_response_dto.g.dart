// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diet_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DietResponseDto _$DietResponseDtoFromJson(Map<String, dynamic> json) =>
    DietResponseDto(
      image: json['image'] == null
          ? null
          : ImageDto.fromJson(json['image'] as Map<String, dynamic>),
      status: json['status'] as String? ?? '',
      recommended: json['recommended'] as String?,
      id: json['_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: DietResponseDto._categoryFromJson(json['category']),
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          [],
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      dailyMealBreakdown:
          (json['dailyMealBreakdown'] as List<dynamic>?)
              ?.map(
                (e) =>
                    DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
      averageRating: json['averageRating'] ?? 0,
      totalRatings: json['totalRatings'] ?? 0,
      totalUsers: json['usersOnDietCount'] ?? 0,
      v: (json['__v'] as num?)?.toInt() ?? 0,
    );

ImageDto _$ImageDtoFromJson(Map<String, dynamic> json) => ImageDto(
  imageUrl: json['imageUrl'] as String? ?? '',
  publicId: json['publicId'] as String? ?? '',
);

MealPlanResponseDto _$MealPlanResponseDtoFromJson(Map<String, dynamic> json) =>
    MealPlanResponseDto(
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

DailyMealBreakdownDto _$DailyMealBreakdownDtoFromJson(
  Map<String, dynamic> json,
) => DailyMealBreakdownDto(
  id: json['_id'] as String? ?? '',
  dayLabel: json['dayLabel'] as String? ?? '',
  meals:
      (json['meals'] as List<dynamic>?)
          ?.map((e) => MealPlanResponseDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  date: json['dayDate'] == null
      ? null
      : DateTime.parse(json['dayDate'] as String),
);
