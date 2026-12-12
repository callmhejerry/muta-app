import 'dart:async';

import 'package:muta_app/user_app/features/home/data/data_source/challenge_datasource/challenge_remote_datasource.dart';
import 'package:muta_app/user_app/features/home/data/data_source/challenge_datasource/local_challenge_datasource.dart';
import 'package:muta_app/user_app/features/home/data/models/challenge_result_dto.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';

class ChallengeRepository implements IChallengeRepository {
  final LocalChallengeDatasource localChallengeDatasource;
  final ChallengeRemoteDatasource remoteChallengeDatasource;

  ChallengeRepository({
    required this.localChallengeDatasource,
    required this.remoteChallengeDatasource,
  });

  final StreamController<DailyChallengeEntity> _dailyChallengeStreamController =
      StreamController.broadcast();

  final StreamController<WeeklyChallengeEntity>
  _weeklyChallengeStreamController = StreamController.broadcast();

  @override
  Future<void> joinChallenge({required String challengeId}) async {
    await remoteChallengeDatasource.joinChallenge(challengeId: challengeId);
  }

  @override
  Future<bool> markChallengeTaskAsComplete({
    required String taskId,
    required String challengeId,
  }) async {
    return await remoteChallengeDatasource.markChallengeTaskAsComplete(
      taskId: taskId,
      challengeId: challengeId,
    );
  }

  @override
  Future<WeeklyChallengeEntity?> getWeeklyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getWeeklyChallenge();

    final weeklyChallenge = challenge?.toEntity();
    if (weeklyChallenge != null) {
      _weeklyChallengeStreamController.add(weeklyChallenge);
      await saveWeeklyChallengeToLocalStorage(weeklyChallenge: weeklyChallenge);
    }

    return weeklyChallenge;
  }

  @override
  Future<ChallengeResultDto> getChallengeResult({
    required String challengeId,
  }) async {
    await joinChallenge(challengeId: challengeId);
    final result = await remoteChallengeDatasource.getChallengeInfo(
      id: challengeId,
    );

    return result;
  }

  @override
  Future<DailyChallengeEntity?> getDailyChallengeEntity() async {
    final challenge = await remoteChallengeDatasource.getDailyChallenge();

    final dailyChallenge = challenge?.toEntity();
    if (dailyChallenge != null) {
      _dailyChallengeStreamController.add(dailyChallenge);
      await saveDailyChallengeToLocalStorage(dailyChallenge: dailyChallenge);
    }

    return dailyChallenge;
  }

  @override
  Future<void> saveDailyChallengeToLocalStorage({
    required DailyChallengeEntity dailyChallenge,
  }) async {
    await localChallengeDatasource.saveDailyChallenge(
      dailyChallenge: dailyChallenge,
    );
  }

  @override
  Future<void> saveWeeklyChallengeToLocalStorage({
    required WeeklyChallengeEntity weeklyChallenge,
  }) async {
    await localChallengeDatasource.saveWeeklyChallenge(
      weeklyChallenge: weeklyChallenge,
    );
  }

  @override
  Future<WeeklyChallengeEntity?> getWeeklyChallengeFromLocalStorage() async {
    return await localChallengeDatasource.getWeeklyChallenge();
  }

  @override
  Future<DailyChallengeEntity?> getDailyChallengeFromLocalStorage() async {
    return await localChallengeDatasource.getDailyChallenge();
  }

  @override
  FutureOr<dynamic> close() async {
    await _dailyChallengeStreamController.close();
    await _weeklyChallengeStreamController.close();
  }

  @override
  Stream<DailyChallengeEntity> get dailyChallengeUpdated =>
      _dailyChallengeStreamController.stream;

  @override
  Stream<WeeklyChallengeEntity> get weeklyChallengeUpdated =>
      _weeklyChallengeStreamController.stream;
}
