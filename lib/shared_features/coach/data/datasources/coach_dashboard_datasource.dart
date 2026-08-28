import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/shared_features/coach/data/models/engagement_response_dto.dart';

class CoachDashboardDatasource {
  final AppClient appClient;

  CoachDashboardDatasource({required this.appClient});

  Future<EngagementResponseDto> getEngagements() async {
    final response = await appClient.get(path: '/users/coach-dashboard');
    return EngagementResponseDto.fromJson(response['data']['message']);
  }

  Future<Map<String, dynamic>> getCoachStats({
    required String selectedPeriod,
  }) async {
    final response = await appClient.get(
      path: '/users/get-client-growth-stats',
      queryParameters: {'range': selectedPeriod},
    );

    return response['data']['message'];
  }

  Future<Map<String, dynamic>> getCoachPerformance() async {
    final response = await appClient.get(
      path: '/users/get-coach-performance-graph',
    );
    return response['data']['message'];
  }
}
