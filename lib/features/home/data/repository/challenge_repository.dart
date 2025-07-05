import 'package:muta_app/features/home/data/data_source/challenge_datasource/challenge_remote_datasource.dart';
import 'package:muta_app/features/home/data/data_source/challenge_datasource/local_challenge_datasource.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class ChallengeRepository {
  final LocalChallengeDatasource localChallengeDatasource;
  final ChallengeRemoteDatasource remoteChallengeDatasource;

  ChallengeRepository({
    required this.localChallengeDatasource,
    required this.remoteChallengeDatasource,
  });

  Future<WeeklyChallengeEntity> getWeeklyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getWeeklyChallenge();
    final weeklyChallenge = challenge.toWeeklyChallengeEntity();
    await saveWeeklyChallengeToLocalStorage(weeklyChallenge: weeklyChallenge);
    return weeklyChallenge;
  }

  Future<DailyChallengeEntity> getDailyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getWeeklyChallenge();
    final dailyChallenge = challenge.toDailyChallengeEntity();
    await saveDailyChallengeToLocalStorage(dailyChallenge: dailyChallenge);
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
