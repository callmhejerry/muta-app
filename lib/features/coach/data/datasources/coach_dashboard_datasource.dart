import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/coach/data/models/engagement_response_dto.dart';

class CoachDashboardDatasource {
  final AppClient appClient;

  CoachDashboardDatasource({required this.appClient});

  Future<EngagementResponseDto> getEngagements() async {
    final response = await appClient.get(path: '/users/coach-dashboard');
    return EngagementResponseDto.fromJson(response['data']['message']);
  }
}
