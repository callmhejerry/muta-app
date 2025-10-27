import 'package:flutter/material.dart';
import 'package:muta_app/core/utils/has_passed.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';

enum MealPlanStatus { initial, none, missed, eaten, loading }

enum MealType {
  breakfast('Breakfast'),
  snack('Snack'),
  lunch('Lunch'),
  dinner('Dinner'),
  unknown('Unknown');

  // Constructor parameter
  const MealType(this.title);

  // Final field (enums should be immutable)
  final String title;

  // Static method to parse from JSON/String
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

  // Alternative using tryParse pattern
  static MealType? tryFromJson(String? mealType) {
    if (mealType == null) return null;

    for (MealType type in MealType.values) {
      if (type.name.toLowerCase() == mealType.toLowerCase()) {
        return type;
      }
    }
    return null;
  }

  // Convert to JSON/String
  String toJson() => name;

  // Override toString for better debugging
  @override
  String toString() => title;
}

class DailyMealBreakdownEntity {
  factory DailyMealBreakdownEntity.fromJson(Map<String, dynamic> json) {
    return DailyMealBreakdownEntity(
      dayLabel: json['dayLabel'] as String,
      dayNumber: json['dayNumber'] as int,
      id: json['id'] as String,
      date:
          json['date'] != null ? DateTime.parse(json['date']).toLocal() : null,
      meals:
          (json['meals'] as List<dynamic>)
              .map((e) => MealEntity.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayLabel': dayLabel,
      'dayNumber': dayNumber,
      'id': id,
      'date': date?.toIso8601String(),
      'meals': meals.map((e) => e.toJson()).toList(),
    };
  }

  final String dayLabel;
  final String id;
  final int dayNumber;
  final DateTime? date;
  final List<MealEntity> meals;

  DailyMealBreakdownEntity({
    required this.dayLabel,
    required this.dayNumber,
    required this.id,
    required this.meals,
    required this.date,
  });

  static DailyMealBreakdownEntity sample = DailyMealBreakdownEntity(
    dayLabel: 'Day 1',
    dayNumber: 1,
    id: "12345",
    date: DateTime.now(),
    meals: List.generate(3, (index) => MealEntity.sample),
  );
}

class MealEntity extends ChangeNotifier {
  final String id;
  final String title;
  final MealType mealType;
  final num carbs;
  final num protein;
  final num fats;
  final num calories;
  final TimeOfDay recommendedTime;
  final TimeOfDay missedBy;

  MealPlanStatus status;

  MealEntity({
    required this.calories,
    required this.carbs,
    required this.id,
    required this.fats,
    required this.mealType,
    required this.missedBy,
    required this.protein,
    required this.recommendedTime,
    required this.title,
    required this.status,
  });

  static MealEntity sample = MealEntity(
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

  void updateStatus(MealPlanStatus status) {
    this.status = status;
    notifyListeners();
  }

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

  factory MealEntity.fromJson(Map<String, dynamic> json) {
    return MealEntity(
      calories: json['calories'] as num,
      carbs: json['carbs'] as num,
      id: json['id'] as String,
      fats: json['fats'] as num,
      mealType: MealType.fromJson(json['mealType'] as String),
      missedBy: TimeOfDay(
        hour: json['missedBy']['hour'] as int,
        minute: json['missedBy']['minute'] as int,
      ),
      protein: json['protein'] as num,
      recommendedTime: TimeOfDay(
        hour: json['recommendedTime']['hour'] as int,
        minute: json['recommendedTime']['minute'] as int,
      ),
      title: json['title'] as String,
      status: MealPlanStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => MealPlanStatus.initial,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calories': calories,
      'carbs': carbs,
      'id': id,
      'fats': fats,
      'mealType': mealType.name,
      'missedBy': {'hour': missedBy.hour, 'minute': missedBy.minute},
      'protein': protein,
      'recommendedTime': {
        'hour': recommendedTime.hour,
        'minute': recommendedTime.minute,
      },
      'title': title,
      'status': status.name,
    };
  }
}
