import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/workout_plans/data/datasource/workout_plan_endpoint.dart';
import 'package:muta_app/user_app/features/workout_plans/data/models/active_workout_plan_response_dto.dart';
import 'package:muta_app/user_app/features/workout_plans/data/models/workout_category_response_dto.dart';
import 'package:muta_app/user_app/features/workout_plans/data/models/workoutplan_response_dto.dart';

class WorkoutPlanDatasource {
  final AppClient appClient;
  WorkoutPlanDatasource({required this.appClient});

  Future<List<WorkoutplanResponseDto>> getPopularWorkoutPlans() async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.popularWorkoutPlans,
    );
    return WorkoutplanResponseDto.toList(response['data']['message']);
  }

  Future<List<WorkoutplanResponseDto>> getCompletedWorkoutPlans({
    String? userId,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.completedWorkoutPlans,
      queryParameters: {"userId": ?userId},
    );
    return WorkoutplanResponseDto.toList(response['data']['plans']);
  }

  Future<List<WorkoutplanResponseDto>> getAllWorkoutplans({
    int limit = 6,
    int page = 1,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getAllWorkoutPlan,
    );
    return WorkoutplanResponseDto.toList(
      response['data']['data']['workoutPlans'],
    );
  }

  Future<ActiveWorkoutPlanResponseDto> joinWorkoutPlan({
    required String workoutPlanId,
  }) async {
    final data = {'workoutplanId': workoutPlanId};
    final response = await appClient.put(
      path: WorkoutPlanEndpoint.joinWorkoutPlan,
      data: data,
    );

    return ActiveWorkoutPlanResponseDto.fromJson(
      response['data']['workoutPlanAction'],
    );
  }

  Future<ActiveWorkoutPlanResponseDto> getWorkoutPlanAction({
    required String workoutPlanId,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getWorkoutPlanAction(workoutPlanId),
    );

    return ActiveWorkoutPlanResponseDto.fromJson(response['data']['message']);
  }

  Future<List<WorkoutplanResponseDto>> getRecommendedWorkoutPlans() async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getRecommendedWorkoutPlans,
    );
    return WorkoutplanResponseDto.toList(response['data']['message']);
  }

  Future<List<ActiveWorkoutPlanResponseDto>> getActiveWorkoutPlans({
    int page = 1,
    int limit = 6,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getActiveWorkoutplan,
    );
    return ActiveWorkoutPlanResponseDto.toList(response['data']['message']);
  }

  Future<dynamic> rateWorkoutPlan({
    required String workoutplanId,
    required double rating,
    String? review,
  }) async {
    final data = {'rating': rating, if (review != null) 'review': review};

    final response = await appClient.post(
      path: WorkoutPlanEndpoint.rateWorkoutPlan(workoutplanId),
      data: data,
    );
    return response;
  }

  Future<dynamic> markWorkoutAsCompleted({
    required String workoutplanRoundId,
    required String workoutPlanId,
  }) async {
    final query = {'select': "all"};
    final data = {
      'workoutplanRoundId': workoutplanRoundId,
      'workoutplanId': workoutPlanId,
    };

    final response = await appClient.put(
      path: WorkoutPlanEndpoint.markWorkoutPlanAsDone,
      data: data,
      queryParameters: query,
    );
    return response;
  }

  Future<dynamic> resetWorkoutPlan({required String workoutPlanId}) async {
    final response = await appClient.put(
      path: WorkoutPlanEndpoint.resetWorkoutPlan,
      data: {'workoutPlanId': workoutPlanId},
    );
    return response;
  }

  Future<List<WorkoutCategoryResponseDto>> getWorkoutplanCategories() async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getWorkoutCategories,
    );

    return WorkoutCategoryResponseDto.toList(response['data']['message']);
  }

  Future<List<WorkoutplanResponseDto>> searchWorkoutByName({
    required String name,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.searchWorkoutPlan,
      queryParameters: {'title': name},
    );

    return WorkoutplanResponseDto.toList(response['data']['message']);
  }

  Future<List<WorkoutplanResponseDto>> getWorkoutPlanByCategory({
    required String categoryId,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getWorkoutPlansByCategory,
      queryParameters: {'id': categoryId},
    );

    return WorkoutplanResponseDto.toList(
      response['data']['data']['workoutplan'],
    );
  }

  Future<List<WorkoutplanResponseDto>> getCoachRecommendedPlan({
    required String coachId,
  }) async {
    final response = await appClient.get(
      path: WorkoutPlanEndpoint.getCoachRecommendedWorkoutplans,
      queryParameters: {'coachId': coachId},
    );

    return (response['data']['message'] as List)
        .map((w) => WorkoutplanResponseDto.fromJson(w['workoutplanId']))
        .toList();
  }

  Future<dynamic> recommendWorkoutPlanForUser({
    required String userId,
    required String workoutPlanId,
  }) async {
    final data = {'userId': userId, 'workoutplanId': workoutPlanId};

    final result = await appClient.post(
      path: WorkoutPlanEndpoint.recommendWorkoutPlan,
      data: data,
    );
    return result;
  }
}
