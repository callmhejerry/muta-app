import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/utils/parse_time.dart';
import 'package:muta_app/user_app/features/diet/data/models/diet_category_response_dto.dart';

import 'package:muta_app/user_app/features/diet/domain/entities/diet_category_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';

part 'diet_response_dto.freezed.dart';
part 'diet_response_dto.g.dart';

@Freezed(toJson: false)
abstract class DietResponseDto with _$DietResponseDto {
  const DietResponseDto._();

  const factory DietResponseDto({
    @JsonKey(name: '_id', defaultValue: '') required String id,
    @JsonKey(defaultValue: '') required String title,
    @JsonKey(defaultValue: '') required String description,
    required ImageDto? image,
    @JsonKey(defaultValue: 0) required int calories,
    @JsonKey(name: 'durationInDays', defaultValue: 0) required int duration,
    @JsonKey(fromJson: DietResponseDto._categoryFromJson)
    required DietCategoryResponseDto category,
    @JsonKey(name: 'tags', defaultValue: []) required List<String> tags,
    @JsonKey(name: 'dietRounds', defaultValue: [])
    required List<DailyMealBreakdownDto> dailyMealBreakdown,
    @JsonKey(name: 'totalRatings', defaultValue: 0)
    required dynamic totalRatings,
    @JsonKey(name: 'numberOfUsers', defaultValue: 0)
    required dynamic totalUsers,
    @JsonKey(name: '__v') dynamic v,
  }) = _DietResponseDto;

  static DietCategoryResponseDto _categoryFromJson(dynamic json) {
    if (json is String) {
      return DietCategoryResponseDto(id: json, title: json);
    } else if (json is Map<String, dynamic>) {
      return DietCategoryResponseDto.fromJson(json);
    }
    return const DietCategoryResponseDto(id: '', title: '');
  }

  factory DietResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DietResponseDtoFromJson(json);

  static DietResponseDto fromCustomJson(Map<String, dynamic> json) {
    final diet = json['dietId'];
    if (diet != null && diet is Map<String, dynamic>) {
      json = diet;
    }

    return DietResponseDto.fromJson(json);
  }

  static List<DietResponseDto> toList(List diets) {
    return diets
        .map(
          (diet) =>
              DietResponseDto.fromCustomJson(diet as Map<String, dynamic>),
        )
        .toList();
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

@Freezed(toJson: false)
abstract class ImageDto with _$ImageDto {
  const ImageDto._();

  const factory ImageDto({
    @JsonKey(defaultValue: '') required String imageUrl,
    @JsonKey(defaultValue: '') required String publicId,
  }) = _ImageDto;

  factory ImageDto.fromJson(Map<String, dynamic> json) =>
      _$ImageDtoFromJson(json);
}

@Freezed(toJson: false)
abstract class MealPlanResponseDto with _$MealPlanResponseDto {
  const MealPlanResponseDto._();

  const factory MealPlanResponseDto({
    @JsonKey(defaultValue: '') required String mealTitle,
    @JsonKey(defaultValue: '') required String mealType,
    @JsonKey(defaultValue: '') required String status,
    @JsonKey(name: 'carbs', defaultValue: 0) required int crabs,
    @JsonKey(defaultValue: 0) required int protein,
    @JsonKey(defaultValue: 0) required int fats,
    @JsonKey(defaultValue: 0) required int calories,
    @JsonKey(defaultValue: '') required String recommendedTime,
    @JsonKey(defaultValue: '') required String missedBy,
    @JsonKey(name: '_id', defaultValue: '') required String id,
  }) = _MealPlanResponseDto;

  factory MealPlanResponseDto.fromJson(Map<String, dynamic> json) =>
      _$MealPlanResponseDtoFromJson(json);

  static MealPlanResponseDto fromCustomJson(Map<String, dynamic> json) {
    final dto = MealPlanResponseDto.fromCustomJson(json);
    if (dto.crabs == 0 && json['crabs'] != null) {
      return dto.copyWith(crabs: (json['crabs'] as num).toInt());
    }
    return dto;
  }

  static List<MealPlanResponseDto> fromList(List meals) {
    return meals
        .map(
          (meal) =>
              MealPlanResponseDto.fromCustomJson(meal as Map<String, dynamic>),
        )
        .toList();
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

@Freezed(toJson: false)
abstract class DailyMealBreakdownDto with _$DailyMealBreakdownDto {
  const DailyMealBreakdownDto._();

  const factory DailyMealBreakdownDto({
    @JsonKey(name: '_id', defaultValue: '') required String id,
    @JsonKey(defaultValue: '') required String dayLabel,
    @JsonKey(name: 'dayDate') DateTime? date,
    @JsonKey(defaultValue: []) required List<MealPlanResponseDto> meals,
  }) = _DailyMealBreakdownDto;

  factory DailyMealBreakdownDto.fromJson(Map<String, dynamic> json) =>
      _$DailyMealBreakdownDtoFromJson(json);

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
