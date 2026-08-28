import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/home/data/models/health_nugget_dto.dart';

class HealthNuggetRemoteDatasource {
  final AppClient appClient;

  HealthNuggetRemoteDatasource({required this.appClient});

  Future<HealthNuggetDto> getHealthNugget() async {
    final response = await appClient.get(path: '/users/daily-nugget');
    return HealthNuggetDto.fromCustomJson(response['data']['message']);
  }

  Future<void> likeAndUnlikeHealthNugget({required String id}) async {
    await appClient.put(path: '/users/like-unlike-nugget/$id');
  }

  Future<void> increaseDownloadCount({required String id}) async {
    await appClient.put(path: '/users/increase-nugget-download-count/$id');
  }

  Future<void> increaseShareCount({required String id}) async {
    await appClient.put(path: '/users/increase-nugget-share-count/$id');
  }
}
