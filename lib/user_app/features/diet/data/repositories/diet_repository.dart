import 'package:muta_app/user_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/active_diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_category_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class DietRepository implements IDietRepository {
  final DietRemoteDatasource dietRemoteDatasource;

  DietRepository({required this.dietRemoteDatasource});

  @override
  Future<List<ActiveDietPlanEntity>> getActiveDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getActiveDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<List<DietPlanEntity>> getAllDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getAllDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future<List<DietCategoryEntity>> getDietCategories() async {
    final categories = await dietRemoteDatasource.getDietCategories();
    return categories.map((dto) => dto.toDietCategoryEntity()).toList();
  }

  @override
  Future<List<DietPlanEntity>> getDietPlanByCategory({
    required String category,
    required String id,
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getDietByCategory(
      title: category,
      id: id,
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future<ActiveDietPlanEntity> getMealPlans({
    required String dietPlanId,
  }) async {
    final response = await dietRemoteDatasource.getDietMealPlans(
      dietId: dietPlanId,
    );
    return response.toEntity();
  }

  @override
  Future<List<DietPlanEntity>> getPopularDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getPopularDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future<List<DietPlanEntity>> getRecommendedDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getRecommendedDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future markMealPlanAsEaten({
    required String mealPlanId,
    required String dietPlanId,
  }) async {
    final response = await dietRemoteDatasource.markMealAsEaten(
      dietPlanId: dietPlanId,
      mealId: mealPlanId,
    );
    return response;
  }

  @override
  Future<ActiveDietPlanEntity> startADietPlan({
    required String dietPlanId,
  }) async {
    final response = await dietRemoteDatasource.joinDietPlan(
      dietPlanId: dietPlanId,
    );

    return response.toEntity();
  }

  @override
  Future<List<DietPlanEntity>> getCompletedDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getCompletedDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future resetADietPlan({required String dietPlanId}) async {
    await dietRemoteDatasource.resetDietPlan(dietPlanId: dietPlanId);
  }

  @override
  Future<List<DietPlanEntity>> searchDietPlanByName({
    required String name,
    required int page,
    required int limit,
  }) async {
    final response = await dietRemoteDatasource.searchDietByTitle(title: name);
    return response.map((dto) => dto.toDietEntity()).toList();
  }

  @override
  Future<dynamic> rateDietPlan({
    required String dietPlanId,
    required num rating,
    String? review,
  }) async {
    final response = await dietRemoteDatasource.rateDietPlan(
      dietId: dietPlanId,
      rating: rating.toInt(),
      review: review,
    );

    return response;
  }

  @override
  Future<List<DietPlanEntity>> getCoachRecommendedDietPlan({
    required String coachId,
  }) async {
    final response = await dietRemoteDatasource.getCoachRecommmendedPlan(
      coachId: coachId,
    );

    return response.map((res) => res.toDietEntity()).toList();
  }

  @override
  Future<dynamic> recommendDietPlan({
    required String userId,
    required String dietId,
  }) async {
    return await dietRemoteDatasource.recommendDietplan(
      dietId: dietId,
      userId: userId,
    );
  }
}
