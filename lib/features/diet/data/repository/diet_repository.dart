import 'package:muta_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/features/diet/data/repository/i_diet_repository.dart';
import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietRepository implements IDietRepository {
  final DietRemoteDatasource dietRemoteDatasource;

  DietRepository({required this.dietRemoteDatasource});

  @override
  Future<List<DietPlanEntity>> getActiveDietPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await dietRemoteDatasource.getActiveDiets(
      page: page,
      limit: limit,
    );
    return response.map((dto) => dto.toDietEntity()).toList();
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
  Future<List<DietCategoryEntity>> getDietCategories() {
    // TODO: implement getDietCategories
    throw UnimplementedError();
  }

  @override
  Future<List<DietPlanEntity>> getDietPlanByCategory({
    required String category,
    int page = 1,
    int limit = 6,
  }) {
    //  final response = await dietRemoteDatasource.g
    throw UnimplementedError();
  }

  @override
  Future<List<Map<int, List<DailyMealBreakdownEntity>>>> getMealPlans({
    required String dietPlanId,
  }) {
    // TODO: implement getMealPlans
    throw UnimplementedError();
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
  }) {
    // TODO: implement markMealPlanAsEaten
    throw UnimplementedError();
  }

  @override
  Future startADietPlan({required String dietPlanId}) {
    // TODO: implement startADietPlan
    throw UnimplementedError();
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
  Future stopADietPlan({required String dietPlanId}) {
    // TODO: implement stopADietPlan
    throw UnimplementedError();
  }
}
