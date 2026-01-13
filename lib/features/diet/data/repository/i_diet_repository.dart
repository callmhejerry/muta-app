import 'dart:core';

import 'package:muta_app/features/diet/data/dto/active_diet_response_dto.dart';
import 'package:muta_app/features/diet/entities/active_diet_plan_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

abstract interface class IDietRepository {
  Future<List<DietCategoryEntity>> getDietCategories();

  Future<List<DietPlanEntity>> getDietPlanByCategory({
    required String category,
    required String id,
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
  Future<List<ActiveDietPlanEntity>> getActiveDietPlans({
    int page = 1,
    int limit = 6,
  });
  Future<List<DietPlanEntity>> getCompletedDietPlans({
    int page = 1,
    int limit = 6,
  });
  Future<ActiveDietResponseDto> getMealPlans({required String dietPlanId});

  Future<ActiveDietResponseDto> startADietPlan({required String dietPlanId});
  Future<dynamic> resetADietPlan({required String dietPlanId});
  Future<List<DietPlanEntity>> searchDietPlanByName({
    required String name,
    required int page,
    required int limit,
  });
  Future<dynamic> markMealPlanAsEaten({
    required String mealPlanId,
    required String dietPlanId,
  });

  Future<dynamic> rateDietPlan({
    required String dietPlanId,
    required num rating,
    String? review,
  });
  Future<dynamic> recommendDietPlan({
    required String userId,
    required String dietId,
  });

  Future<List<DietPlanEntity>> getCoachRecommendedDietPlan({
    required String coachId,
  });
}
