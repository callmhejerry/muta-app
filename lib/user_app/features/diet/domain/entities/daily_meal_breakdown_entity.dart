import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/core/utils/has_passed.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';

part 'daily_meal_breakdown_entity.freezed.dart';

enum MealPlanStatus { initial, none, missed, eaten, loading }

enum MealType {
  breakfast('Breakfast'),
  snack('Snack'),
  lunch('Lunch'),
  dinner('Dinner'),
  unknown('Unknown');

  const MealType(this.title);
  final String title;

  static MealType fromJson(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return MealType.breakfast;
      case 'snack':
        return MealType.snack;
      case 'lunch':
        return MealType.lunch;
      case 'dinner':
        return MealType.dinner;
      default:
        return MealType.unknown;
    }
  }

  static MealType? tryFromJson(String? mealType) {
    if (mealType == null) return null;
    for (MealType type in MealType.values) {
      if (type.name.toLowerCase() == mealType.toLowerCase()) {
        return type;
      }
    }
    return null;
  }

  String toJson() => name;

  @override
  String toString() => title;
}

@freezed
abstract class DailyMealBreakdownEntity with _$DailyMealBreakdownEntity {
  const factory DailyMealBreakdownEntity({
    required String dayLabel,
    required String id,
    required int dayNumber,
    required DateTime? date,
    required List<MealEntity> meals,
  }) = _DailyMealBreakdownEntity;

  const DailyMealBreakdownEntity._();

  static DailyMealBreakdownEntity get sample => DailyMealBreakdownEntity(
    dayLabel: 'Day 1',
    dayNumber: 1,
    id: "12345",
    date: DateTime.now(),
    meals: List.generate(3, (index) => MealEntity.sample),
  );
}

@freezed
abstract class MealEntity with _$MealEntity {
  const factory MealEntity({
    required String id,
    required String title,
    required MealType mealType,
    required num carbs,
    required num protein,
    required num fats,
    required num calories,
    required TimeOfDay recommendedTime,
    required TimeOfDay missedBy,
    required MealPlanStatus status,
  }) = _MealEntity;

  const MealEntity._();

  static MealEntity get sample => MealEntity(
    calories: 120,
    carbs: 230,
    id: "123456",
    fats: 200,
    mealType: MealType.breakfast,
    missedBy: TimeOfDay.now(),
    protein: 100,
    recommendedTime: TimeOfDay.now(),
    title: "Bread and oil beans",
    status: MealPlanStatus.none,
  );

  MealPlanStatus getAccurateMealStatus({
    required DateTime? day,
    required DietPlanStatus dietPlanStatus,
  }) {
    if (status == MealPlanStatus.loading) return MealPlanStatus.loading;
    if (status == MealPlanStatus.eaten) return MealPlanStatus.eaten;
    if (dietPlanStatus == DietPlanStatus.notStarted) return MealPlanStatus.none;

    if (day == null) return MealPlanStatus.initial;

    final missedByTime = day.copyWith(
      hour: missedBy.hour,
      minute: missedBy.minute,
    );

    final checkIfTimeHasPassedMissedTime = hasPassed(missedByTime);
    if (checkIfTimeHasPassedMissedTime) return MealPlanStatus.missed;

    return MealPlanStatus.initial;
  }
}
