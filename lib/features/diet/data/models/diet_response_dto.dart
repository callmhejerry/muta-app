import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/core/utils/parse_time.dart';
import 'package:muta_app/features/diet/data/models/diet_category_response_dto.dart';
import 'package:muta_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/domain/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/domain/entities/diet_plan_entity.dart';

part 'diet_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class DietResponseDto {
  final ImageDto? image;
  @JsonKey(defaultValue: '')
  final String status;
  final String? recommended;
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String title;
  @JsonKey(defaultValue: '')
  final String description;
  @JsonKey(fromJson: _categoryFromJson)
  final DietCategoryResponseDto category;
  @JsonKey(defaultValue: 0)
  final int calories;
  @JsonKey(defaultValue: [])
  final List<String> tags;
  @JsonKey(defaultValue: 0)
  final int duration;
  @JsonKey(defaultValue: [])
  final List<DailyMealBreakdownDto> dailyMealBreakdown;
  @JsonKey(defaultValue: '')
  final String createdAt;
  @JsonKey(defaultValue: '')
  final String updatedAt;
  @JsonKey(defaultValue: 0)
  final dynamic totalRatings;
  @JsonKey(name: 'usersOnDietCount', defaultValue: 0)
  final dynamic totalUsers;
  @JsonKey(defaultValue: 0)
  final dynamic averageRating;
  @JsonKey(name: '__v', defaultValue: 0)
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

  static DietCategoryResponseDto _categoryFromJson(dynamic json) {
    if (json is String) {
      return DietCategoryResponseDto(id: json, title: json);
    } else if (json is Map<String, dynamic>) {
      return DietCategoryResponseDto.fromJson(json);
    }
    return DietCategoryResponseDto(id: '', title: '');
  }

  factory DietResponseDto.fromJson(Map<String, dynamic> json) {
    final diet = json['dietId'];
    if (diet != null && diet is Map<String, dynamic>) {
      return _$DietResponseDtoFromJson(diet);
    }
    return _$DietResponseDtoFromJson(json);
  }

  static List<DietResponseDto> toList(List diets) {
    return diets.map((diet) => DietResponseDto.fromJson(diet as Map<String, dynamic>)).toList();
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
      rating: (totalRatings as num?)?.toInt() ?? 0,
      tags: tags,
      users: (totalUsers as num?)?.toInt() ?? 0,
      days: duration,
    );
  }
}

@JsonSerializable(createToJson: false)
class ImageDto {
  @JsonKey(defaultValue: '')
  final String imageUrl;
  @JsonKey(defaultValue: '')
  final String publicId;

  ImageDto({required this.imageUrl, required this.publicId});

  factory ImageDto.fromJson(Map<String, dynamic> json) => _$ImageDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class MealPlanResponseDto {
  @JsonKey(defaultValue: '')
  final String mealTitle;
  @JsonKey(defaultValue: '')
  final String mealType;
  @JsonKey(defaultValue: '')
  final String status;
  @JsonKey(name: 'carbs', defaultValue: 0)
  final int crabs;
  @JsonKey(defaultValue: 0)
  final int protein;
  @JsonKey(defaultValue: 0)
  final int fats;
  @JsonKey(defaultValue: 0)
  final int calories;
  @JsonKey(defaultValue: '')
  final String recommendedTime;
  @JsonKey(defaultValue: '')
  final String missedBy;
  @JsonKey(name: '_id', defaultValue: '')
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
    // Custom mapping for crabs fallback
    final dto = _$MealPlanResponseDtoFromJson(json);
    if (dto.crabs == 0 && json['crabs'] != null) {
      return MealPlanResponseDto(
        mealTitle: dto.mealTitle,
        mealType: dto.mealType,
        status: dto.status,
        crabs: (json['crabs'] as num).toInt(),
        protein: dto.protein,
        fats: dto.fats,
        calories: dto.calories,
        recommendedTime: dto.recommendedTime,
        missedBy: dto.missedBy,
        id: dto.id,
      );
    }
    return dto;
  }

  static List<MealPlanResponseDto> fromList(List meals) {
    return meals.map((meal) => MealPlanResponseDto.fromJson(meal as Map<String, dynamic>)).toList();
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
      mealType: MealType.tryFromJson(mealType) ?? MealType.unknown,
      missedBy: parseTime(missedBy),
      protein: protein,
      recommendedTime: parseTime(recommendedTime),
      title: mealTitle,
      status: mealPlanStatus,
    );
  }
}

@JsonSerializable(createToJson: false)
class DailyMealBreakdownDto {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String dayLabel;
  @JsonKey(name: 'dayDate')
  final DateTime? date;
  @JsonKey(defaultValue: [])
  final List<MealPlanResponseDto> meals;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int index;

  DailyMealBreakdownDto({
    required this.id,
    required this.dayLabel,
    this.index = 0,
    required this.meals,
    required this.date,
  });

  factory DailyMealBreakdownDto.fromJson(Map<String, dynamic> json) => _$DailyMealBreakdownDtoFromJson(json);

  DailyMealBreakdownEntity toDailyMealBreakdownEntity({
    required int dayNumber,
  }) {
    return DailyMealBreakdownEntity(
      dayLabel: dayLabel,
      date: date?.toLocal(),
      dayNumber: dayNumber,
      id: id,
      meals: meals.map((meal) => meal.toMealEntity()).toList(),
    );
  }
}
