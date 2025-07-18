import 'package:flutter/widgets.dart';

enum MealPlanStatus { initial, none, missed, eaten, loading }

enum MealType {
  breakfast,
  snack,
  lunch,
  dinner;

  static MealType fromJson(String mealType) {
    if (mealType.toLowerCase() == 'breakfast') return MealType.breakfast;
    if (mealType.toLowerCase() == 'snack') return MealType.snack;
    if (mealType.toLowerCase() == 'lunch') return MealType.lunch;
    if (mealType.toLowerCase() == 'dinner') return MealType.dinner;

    return MealType.breakfast;
  }
}

class DailyMealBreakdownEntity extends ChangeNotifier {
  final String id;
  final String title;
  final MealType mealType;
  final num carbs;
  final num protein;
  final num fats;
  final num calories;
  final DateTime recommendedTime;
  final DateTime missedBy;

  MealPlanStatus status;

  DailyMealBreakdownEntity({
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

  static DailyMealBreakdownEntity sample = DailyMealBreakdownEntity(
    calories: 120,
    carbs: 230,
    id: "123456",
    fats: 200,
    mealType: MealType.breakfast,
    missedBy: DateTime.now(),
    protein: 100,
    recommendedTime: DateTime.now(),
    title: "Bread and oil beans",
    status: MealPlanStatus.none,
  );

  void updateStatus(MealPlanStatus status) {
    this.status = status;
    notifyListeners();
  }
}
