import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/diet/data/datasource/diet_endpoint.dart';
import 'package:muta_app/features/diet/data/dto/diet_response_dto.dart';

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
    return DietResponseDto.fromJson(response['data']['message']);
  }

  Future<List<DietResponseDto>> getRecommendedDiets({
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

  Future<List<DietResponseDto>> getActiveDiets({
    int page = 1,
    int limit = 6,
  }) async {
    final query = {'page': page, 'limit': limit};
    final response = await appClient.get(
      path: DietEndpoint.activeDiets,
      queryParameters: query,
    );
    return DietResponseDto.toList(response['data']['data']['diets']);
  }

  Future<dynamic> joinDietPlan({required String dietPlanId}) async {
    final data = {'dietId': dietPlanId};
    final response = await appClient.put(
      path: DietEndpoint.joinDietPlan,
      data: data,
    );

    return response;
  }

  Future<dynamic> resetDietPlan({required String dietPlanId}) async {
    final data = {'dietId': dietPlanId};
    final response = await appClient.put(
      path: DietEndpoint.resetDietPlan,
      data: data,
    );

    return response;
  }
}
