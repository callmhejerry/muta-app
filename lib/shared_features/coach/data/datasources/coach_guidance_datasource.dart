import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/shared_features/coach/data/models/coach_guidance_response.dart';

class CoachGuidanceDatasource {
  final AppClient appClient;

  CoachGuidanceDatasource({required this.appClient});

  Future<CoachGuidanceResponse> createCoachGuidance({
    required String guidance,
    required String userId,
  }) async {
    final data = {'text': guidance, 'userId': userId};
    final response = await appClient.post(
      path: '/users/coach-guidance',
      data: data,
    );
    return CoachGuidanceResponse.fromJson(response['data']['message']);
  }

  Future<List<CoachGuidanceResponse>> getCoachGuidance() async {
    final response = await appClient.get(
      path: '/users/get-user-coach-guidance',
    );
    final List<dynamic> guidanceList = response['data']['message'] ?? [];
    return guidanceList
        .map((guidance) => CoachGuidanceResponse.fromJson(guidance))
        .toList();
  }

  Future<dynamic> markCoachGuidanceAsDone({
    required String coachGuidanceId,
  }) async {
    final response = await appClient.put(
      path: "/users/update-coach-guidance-as-done/$coachGuidanceId",
    );
    return response['data'];
  }

  Future<dynamic> updateCoachGuidance({
    required String coachGuidanceId,
    required String message,
  }) async {
    final response = await appClient.put(
      path: "/users/update-coach-guidance/$coachGuidanceId",
      data: {'text': message},
    );
    return response['data'];
  }
}
