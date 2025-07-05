import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/challenge_endpoint.dart';
import 'package:muta_app/features/home/data/dto/challenge_dto.dart';

class ChallengeRemoteDatasource {
  final AppClient appClient;
  ChallengeRemoteDatasource({required this.appClient});

  Future<List<ChallengeDto>> getChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getAllChallenge,
    );
    return ChallengeDto.toList(response['data']['message']);
  }

  Future<ChallengeDto> getWeeklyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getAllChallenge,
      queryParameters: {'type': 'weekly'},
    );

    return ChallengeDto.fromJson(response['data']['message'][0]);
  }

  Future<ChallengeDto> getDailyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getAllChallenge,
      queryParameters: {'type': 'daily'},
    );
    return ChallengeDto.fromJson(response['data']['message']);
  }

  Future<ChallengeDto> getChallengeById({required String id}) async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getChallegeById,
      queryParameters: {'type': id},
    );
    return ChallengeDto.fromJson(response['data']['message']);
  }
}
