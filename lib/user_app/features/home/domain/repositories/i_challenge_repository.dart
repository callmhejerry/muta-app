import 'dart:async';

import 'package:muta_app/user_app/features/home/data/models/challenge_result_dto.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';

abstract class IChallengeRepository {
  Future<void> joinChallenge({required String challengeId});

  Future<bool> markChallengeTaskAsComplete({
    required String taskId,
    required String challengeId,
  });

  Future<WeeklyChallengeEntity?> getWeeklyChallengeEntity();

  Future<ChallengeResultDto> getChallengeResult({required String challengeId});

  Future<DailyChallengeEntity?> getDailyChallengeEntity();

  Future<void> saveDailyChallengeToLocalStorage({
    required DailyChallengeEntity dailyChallenge,
  });

  Future<void> saveWeeklyChallengeToLocalStorage({
    required WeeklyChallengeEntity weeklyChallenge,
  });

  Future<WeeklyChallengeEntity?> getWeeklyChallengeFromLocalStorage();

  Future<DailyChallengeEntity?> getDailyChallengeFromLocalStorage();

  Stream<WeeklyChallengeEntity> get weeklyChallengeUpdated;
  Stream<DailyChallengeEntity> get dailyChallengeUpdated;

  FutureOr close();
}
