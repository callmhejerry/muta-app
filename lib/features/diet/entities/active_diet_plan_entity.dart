import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class ActiveDietPlanEntity {
  final DietPlanEntity dietPlan;
  final String status;
  final List<DailyMealBreakdownEntity> mealPlans;
  final int daysCompleted;
  final DateTime startTime;
  final DateTime endTime;
  final int totalUsers;
  final int totalRating;

  ActiveDietPlanEntity({
    required this.daysCompleted,
    required this.dietPlan,
    required this.mealPlans,
    required this.status,
    required this.endTime,
    required this.startTime,
    required this.totalRating,
    required this.totalUsers,
  });
}
