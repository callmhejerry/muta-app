import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/diet/data/datasource/diet_endpoint.dart';
import 'package:muta_app/user_app/features/diet/data/models/active_diet_response_dto.dart';
import 'package:muta_app/user_app/features/diet/data/models/diet_response_dto.dart';

import '../models/diet_category_response_dto.dart';

class DietRemoteDatasource {
  final AppClient appClient;

  DietRemoteDatasource({required this.appClient});

  Future<List<DietResponseDto>> getAllDiets({
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.getAllDiets,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['data']['diets']);
  }

  Future<DietResponseDto> getDiet() async {
    final response = await appClient.get(path: DietEndpoint.getDiet);
    return DietResponseDto.fromCustomJson(response['data']['message']);
  }

  Future<List<DietResponseDto>> getRecommendedDiets({
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.recommendedDiets,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['message']);
  }

  Future<List<DietResponseDto>> getPopularDiets({
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.getAllDiets,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['data']['diets']);
  }

  Future<List<DietResponseDto>> getCompletedDiets({
    String? userId,
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit, "userId": ?userId};
    final response = await appClient.get(
      path: DietEndpoint.getCompletedDiets,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['plans']);
  }

  Future<List<ActiveDietResponseDto>> getActiveDiets({
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.activeDiets,
      queryParameters: query,
    );
    return ActiveDietResponseDto.fromList(response['data']['message']);
  }

  Future<ActiveDietResponseDto> joinDietPlan({
    required String dietPlanId,
  }) async {
    final data = {'dietId': dietPlanId};
    final response = await appClient.put(
      path: DietEndpoint.joinDietPlan,
      data: data,
    );

    return ActiveDietResponseDto.fromCustomJson(response['data']['diet']);
  }

  Future<dynamic> resetDietPlan({required String dietPlanId}) async {
    final data = {'dietId': dietPlanId};
    final response = await appClient.put(
      path: DietEndpoint.resetDietPlan,
      data: data,
    );

    return response;
  }

  Future<List<DietCategoryResponseDto>> getDietCategories() async {
    final response = await appClient.get(path: DietEndpoint.getDietCategories);
    return DietCategoryResponseDto.toList(response['data']['message']);
  }

  Future<List<DietResponseDto>> searchDietByTitle({
    required String title,
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'title': title};
    final response = await appClient.get(
      path: DietEndpoint.getDietByTitle,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['message']);
  }

  Future<List<DietResponseDto>> getDietByCategory({
    required String id,
    required String title,
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.getDietByCategory(id),
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['data']['diets']);
  }

  Future<dynamic> rateDietPlan({
    required String dietId,
    required int rating,
    String? review,
  }) async {
    final data = {
      'dietId': dietId,
      'rating': rating,
      if (review != null) 'review': review,
    };

    final response = await appClient.post(
      path: DietEndpoint.rateDietPlan,
      data: data,
    );
    return response;
  }

  Future<ActiveDietResponseDto> getDietMealPlans({
    required String dietId,
  }) async {
    final response = await appClient.get(
      path: DietEndpoint.getDietMealPlans(dietId),
    );

    return ActiveDietResponseDto.fromCustomJson(response['data']['message']);
  }

  Future<dynamic> markMealAsEaten({
    required String dietPlanId,
    required String mealId,
    String status = "completed",
  }) async {
    final data = {'dietId': dietPlanId, 'dietTaskId': mealId, 'status': status};

    final response = await appClient.put(
      path: DietEndpoint.markMealAsEaten,
      data: data,
    );
    return response;
  }

  Future<dynamic> recommendDietplan({
    required String dietId,
    required String userId,
  }) async {
    final data = {'dietId': dietId, 'userId': userId};
    final response = await appClient.post(
      path: DietEndpoint.recommendDietPlan,
      data: data,
    );

    return response;
  }

  Future<List<DietResponseDto>> getCoachRecommmendedPlan({
    required String coachId,
  }) async {
    final response = await appClient.get(
      path: DietEndpoint.getCoachRecommendedPlan,
      queryParameters: {'coachId': coachId},
    );
    return DietResponseDto.toList(response['data']['message']);
  }
}
