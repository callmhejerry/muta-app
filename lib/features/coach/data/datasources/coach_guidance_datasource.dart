import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/coach/data/models/coach_guidance_response.dart';

class CoachGuidanceDatasource {
  final AppClient appClient;

  CoachGuidanceDatasource({required this.appClient});

  Future<CoachGuidanceResponse> createCoachGuidance({
    required String guidance,
    required String userId,
  }) async {
    final data = {'text': guidance, 'userId': userId};
    final response = await appClient.post(path: '/coach-guidance', data: data);
    return CoachGuidanceResponse.fromJson(response['data']);
  }
}
