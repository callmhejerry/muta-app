import 'dart:core';

import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

abstract interface class IDietRepository {
  Future<List<DietCategoryEntity>> getDietCategories();
  Future<List<DietPlanEntity>> getDietPlanByCategory({
    required String category,
  });
  Future<List<DietPlanEntity>> getRecommendedDietPlans();
  Future<List<DietCategoryEntity>> getAllDietPlans();
  Future<List<DietCategoryEntity>> getPopularDietPlans();
  Future<List<DietCategoryEntity>> getActiveDietPlans();
  Future<List<Map<int, List<DailyMealBreakdownEntity>>>> getMealPlans({
    required String dietPlanId,
  });

  Future<dynamic> startADietPlan({required String dietPlanId});
  Future<dynamic> markMealPlanAsEaten({
    required String mealPlanId,
    required String dietPlanId,
  });
}
