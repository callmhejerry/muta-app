import 'package:flutter/widgets.dart';

enum MealPlanStatus { none, missed, eaten }

class DailyMealBreakdownEntity extends ChangeNotifier {
  final String id;
  final String title;
  final String mealType;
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
    mealType: "Break fast",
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
