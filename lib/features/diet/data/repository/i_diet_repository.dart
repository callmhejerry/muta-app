import 'dart:core';

import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

abstract interface class IDietRepository {
  Future<List<DietCategoryEntity>> getDietCategories();

  Future<List<DietPlanEntity>> getDietPlanByCategory({
    required String category,
    int page = 1,
    int limit = 6,
  });

  Future<List<DietPlanEntity>> getRecommendedDietPlans({
    int page = 1,
    int limit = 6,
  });

  Future<List<DietPlanEntity>> getAllDietPlans({int page = 1, int limit = 6});
  Future<List<DietPlanEntity>> getPopularDietPlans({
    int page = 1,
    int limit = 6,
  });
  Future<List<DietPlanEntity>> getActiveDietPlans({
    int page = 1,
    int limit = 6,
  });
  Future<List<DietPlanEntity>> getCompletedDietPlans({
    int page = 1,
    int limit = 6,
  });
  Future<List<Map<int, List<DailyMealBreakdownEntity>>>> getMealPlans({
    required String dietPlanId,
  });

  Future<dynamic> startADietPlan({required String dietPlanId});
  Future<dynamic> stopADietPlan({required String dietPlanId});
  Future<dynamic> markMealPlanAsEaten({
    required String mealPlanId,
    required String dietPlanId,
  });
}
