import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/home/data/data_source/challenge_datasource/challenge_endpoint.dart';
import 'package:muta_app/user_app/features/home/data/models/challenge_result_dto.dart';
import 'package:muta_app/user_app/features/home/data/models/daily_challenge_response_dto.dart';
import 'package:muta_app/user_app/features/home/data/models/weekly_challenge_response_dto.dart';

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

  Future<WeeklyChallengeResponseDto?> getWeeklyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getWeeklyChallenge,
    );

    final weeklyChallenge = response['data']['message'];

    if (weeklyChallenge is Map<String, dynamic> && weeklyChallenge.isEmpty) {
      return null;
    }
    return WeeklyChallengeResponseDto.fromCustomJson(weeklyChallenge);
  }

  Future<DailyChallengeResponseDto?> getDailyChallenge() async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getDailyChallenge,
    );

    final dailyChallenge = response['data']['message'];

    if (dailyChallenge is Map<String, dynamic> && dailyChallenge.isEmpty) {
      return null;
    }
    return DailyChallengeResponseDto.fromCustomJson(dailyChallenge);
  }

  Future<ChallengeResultDto> getChallengeInfo({required String id}) async {
    final response = await appClient.get(
      path: ChallengeEndpoint.getChallengeInfo(id),
    );
    return ChallengeResultDto.fromCustomJson(response['data']['message']);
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
