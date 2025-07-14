import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/challenge_endpoint.dart';
import 'package:muta_app/features/home/data/dto/challenge_result_dto.dart';
import 'package:muta_app/features/home/data/dto/daily_challenge_response_dto.dart';
import 'package:muta_app/features/home/data/dto/weekly_challenge_response_dto.dart';

class ChallengeRemoteDatasource {
  final AppClient appClient;
  ChallengeRemoteDatasource({required this.appClient});

  Future<bool> joinChallenge({required String challengeId}) async {
    final data = {"challengeId": challengeId};
    final response = await appClient.put(
      path: ChallengeEndpoint.joinChallenge,
      data: data,
    );
    return response['success'];
  }

  Future<WeeklyChallengeResponseDto> getWeeklyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getWeeklyChallenge,
    );
    return WeeklyChallengeResponseDto.fromJson(response['data']['message']);
  }

  Future<DailyChallengeResponseDto> getDailyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getDailyChallenge,
    );
    return DailyChallengeResponseDto.fromJson(response['data']['message']);
  }

  Future<ChallengeResultDto> getChallengeInfo({required String id}) async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getChallengeInfo(id),
    );
    return ChallengeResultDto.fromJson(
      response['data']['message']['challengeAction'],
    );
  }

  Future<bool> markChallengeTaskAsComplete({
    required String taskId,
    required String challengeId,
  }) async {
    final data = {"challengeId": challengeId, "challengeTaskId": taskId};

    final response = await appClient.put(
      path: ChallengeEndpoint.markChallengeTaskAsCompeleted,
      data: data,
    );
    return response['success'];
  }
}
