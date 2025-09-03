import 'package:muta_app/features/home/data/data_source/challenge_datasource/challenge_remote_datasource.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/local_challenge_datasource.dart';
import 'package:muta_app/features/home/data/dto/challenge_result_dto.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class ChallengeRepository {
  final LocalChallengeDatasource localChallengeDatasource;
  final ChallengeRemoteDatasource remoteChallengeDatasource;

  ChallengeRepository({
    required this.localChallengeDatasource,
    required this.remoteChallengeDatasource,
  });

  Future<void> joinChallenge({required String challengeId}) async {
    await remoteChallengeDatasource.joinChallenge(challengeId: challengeId);
  }

  Future<bool> markChallengeTaskAsComplete({
    required String taskId,
    required String challengeId,
  }) async {
    return await remoteChallengeDatasource.markChallengeTaskAsComplete(
      taskId: taskId,
      challengeId: challengeId,
    );
  }

  Future<WeeklyChallengeEntity?> getWeeklyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getWeeklyChallenge();

    final weeklyChallenge = challenge?.toWeeklyChallengeEntity();
    if (weeklyChallenge != null) {
      await saveWeeklyChallengeToLocalStorage(weeklyChallenge: weeklyChallenge);
    }

    return weeklyChallenge;
  }

  Future<ChallengeResultDto> getChallengeResult({
    required String challengeId,
  }) async {
    await joinChallenge(challengeId: challengeId);
    final result = await remoteChallengeDatasource.getChallengeInfo(
      id: challengeId,
    );

    return result;
  }

  Future<DailyChallengeEntity?> getDailyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getDailyChallenge();

    final dailyChallenge = challenge?.toDailyChallengeEntity();
    if (dailyChallenge != null) {
      await saveDailyChallengeToLocalStorage(dailyChallenge: dailyChallenge);
    }

    return dailyChallenge;
  }

  Future<void> saveDailyChallengeToLocalStorage({
    required DailyChallengeEntity dailyChallenge,
  }) async {
    await localChallengeDatasource.saveDailyChallenge(
      dailyChallenge: dailyChallenge,
    );
  }

  Future<void> saveWeeklyChallengeToLocalStorage({
    required WeeklyChallengeEntity weeklyChallenge,
  }) async {
    await localChallengeDatasource.saveWeeklyChallenge(
      weeklyChallenge: weeklyChallenge,
    );
  }

  Future<WeeklyChallengeEntity?> getWeeklyChallengeFromLocalStorage() async {
    return await localChallengeDatasource.getWeeklyChallenge();
  }

  Future<DailyChallengeEntity?> getDailyChallengeFromLocalStorage() async {
    return await localChallengeDatasource.getDailyChallenge();
  }
}
