import 'package:muta_app/core/utils/parse_time.dart';
import 'package:muta_app/features/diet/data/dto/diet_category_response_dto.dart';
import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietResponseDto {
  final ImageDto? image;
  final String status;
  final String? recommended;
  final String id;
  final String title;
  final String description;
  final DietCategoryResponseDto category;
  final int calories;
  final List<String> tags;
  final int duration;
  final List<DailyMealBreakdownDto> dailyMealBreakdown;
  final String createdAt;
  final String updatedAt;
  final dynamic totalRatings;
  final dynamic totalUsers;
  final dynamic averageRating;
  final int v;

  DietResponseDto({
    required this.image,
    required this.status,
    required this.recommended,
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.calories,
    required this.tags,
    required this.duration,
    required this.dailyMealBreakdown,
    required this.createdAt,
    required this.updatedAt,
    required this.averageRating,
    required this.totalRatings,
    required this.totalUsers,
    required this.v,
  });

  factory DietResponseDto.fromJson(Map<String, dynamic> json) {
    final diet = json['dietId'];
    if (diet != null && diet is Map<String, dynamic>) {
      json = diet;
    }

    return DietResponseDto(
      totalUsers: json['usersOnDietCount'],
      averageRating: json['averageRating'],
      totalRatings: json['totalRatings'],
      image: json['image'] != null ? ImageDto.fromJson(json['image']) : null,
      status: json['status'] as String,
      recommended: json['recommended'],
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category:
          json['category'] is String
              ? DietCategoryResponseDto(
                id: json['category'],
                title: json['category'],
              )
              : DietCategoryResponseDto.fromJson(json['category']),
      calories: json['calories'] as int,
      tags: List<String>.from(json['tags']),
      duration: json['duration'] as int,
      dailyMealBreakdown: List.generate(
        (json['dailyMealBreakdown'] as List).length,
        (index) {
          final e = (json['dailyMealBreakdown'] as List)[index];
          return DailyMealBreakdownDto.fromJson(e as Map<String, dynamic>);
        },
      ),
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as int,
    );
  }

  static List<DietResponseDto> toList(List diets) {
    return diets.map((diet) => DietResponseDto.fromJson(diet)).toList();
  }

  DietPlanEntity toDietEntity() {
    return DietPlanEntity(
      organizedMealPlans: List.generate(dailyMealBreakdown.length, (index) {
        final dmb = dailyMealBreakdown[index];
        return dmb.toDailyMealBreakdownEntity(dayNumber: index + 1);
      }),
      id: id,
      calories: calories,
      category: DietCategoryEntity(title: category.title, id: category.id),
      image: image?.imageUrl,
      planDescription: description,
      planTitle: title,
      rating: totalRatings,
      tags: tags,
      users: totalUsers ?? 0,
      days: duration,
    );
  }
}

class ImageDto {
  final String imageUrl;
  final String publicId;

  ImageDto({required this.imageUrl, required this.publicId});

  factory ImageDto.fromJson(Map<String, dynamic> json) {
    return ImageDto(
      imageUrl: json['imageUrl'] as String,
      publicId: json['publicId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'imageUrl': imageUrl, 'publicId': publicId};
  }
}

class MealPlanResponseDto {
  final String mealTitle;
  final String mealType;
  final String status;
  final int crabs;
  final int protein;
  final int fats;
  final int calories;
  final String recommendedTime;
  final String missedBy;
  final String id;

  MealPlanResponseDto({
    required this.mealTitle,
    required this.mealType,
    required this.status,
    required this.crabs,
    required this.protein,
    required this.fats,
    required this.calories,
    required this.recommendedTime,
    required this.missedBy,
    required this.id,
  });

  factory MealPlanResponseDto.fromJson(Map<String, dynamic> json) {
    return MealPlanResponseDto(
      mealTitle: json['mealTitle'] as String,
      crabs: json['carbs'] ?? json['crabs'] ?? 0,
      protein: json['protein'] as int,
      fats: json['fats'] as int,
      mealType: json['mealType'],
      status: json['status'],
      calories: json['calories'] as int,
      recommendedTime: json['recommendedTime'] as String,
      missedBy: json['missedBy'] as String,
      id: json['_id'],
    );
  }

  static List<MealPlanResponseDto> fromList(List meals) {
    return meals.map((meal) => MealPlanResponseDto.fromJson(meal)).toList();
  }

  MealEntity toMealEntity() {
    final MealPlanStatus mealPlanStatus = switch (status.toLowerCase()) {
      'in-progress' => MealPlanStatus.initial,
      'completed' => MealPlanStatus.eaten,
      'missed' => MealPlanStatus.missed,
      _ => MealPlanStatus.none,
    };

    return MealEntity(
      calories: calories,
      carbs: crabs,
      id: id,
      fats: fats,
      mealType: MealType.fromJson(mealType),
      missedBy: parseTime(missedBy),
      protein: protein,
      recommendedTime: parseTime(recommendedTime),
      title: mealTitle,
      status: mealPlanStatus,
    );
  }
}

class DailyMealBreakdownDto {
  final String id;
  final String dayLabel;
  final DateTime? date;
  final List<MealPlanResponseDto> meals;
  final int index;

  DailyMealBreakdownDto({
    required this.id,
    required this.dayLabel,
    required this.index,
    required this.meals,
    required this.date,
  });

  factory DailyMealBreakdownDto.fromJson(
    Map<String, dynamic> json, {
    int index = 0,
  }) {
    return DailyMealBreakdownDto(
      id: json['_id'] as String,
      date:
          json['dayDate'] != null
              ? DateTime.parse(json['dayDate']).toLocal()
              : null,
      dayLabel: json['dayLabel'],
      index: index,
      meals: MealPlanResponseDto.fromList(json['meals']),
    );
  }

  DailyMealBreakdownEntity toDailyMealBreakdownEntity({
    required int dayNumber,
  }) {
    return DailyMealBreakdownEntity(
      dayLabel: dayLabel,
      date: date,
      dayNumber: dayNumber,
      id: id,
      meals: meals.map((meal) => meal.toMealEntity()).toList(),
    );
  }
}
