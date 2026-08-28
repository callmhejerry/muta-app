import 'dart:convert';

import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalChallengeDatasource {
  static const _dailyChallengeKey = 'daily-challenge';
  static const _weeklyChallengeKey = 'weekly-challenge';

  Future<void> saveDailyChallenge({
    required DailyChallengeEntity dailyChallenge,
  }) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(
      _dailyChallengeKey,
      jsonEncode(dailyChallenge.toJson()),
    );
  }

  Future<void> saveWeeklyChallenge({
    required WeeklyChallengeEntity weeklyChallenge,
  }) async {
    final pref = await SharedPreferences.getInstance();
    final weeklyChallengeJson = weeklyChallenge.toJson();
    await pref.setString(_weeklyChallengeKey, jsonEncode(weeklyChallengeJson));
  }

  Future<DailyChallengeEntity?> getDailyChallenge() async {
    final pref = await SharedPreferences.getInstance();
    final dailyChallengeString = pref.getString(_dailyChallengeKey);
    if (dailyChallengeString == null) return null;
    try {
      final dailyChallengeJson = jsonDecode(dailyChallengeString);
      return DailyChallengeEntity.fromJson(dailyChallengeJson);
    } catch (e) {
      throw Exception("Unable to format Json");
    }
  }

  Future<WeeklyChallengeEntity?> getWeeklyChallenge() async {
    final pref = await SharedPreferences.getInstance();
    final weeklyChallengeString = pref.getString(_weeklyChallengeKey);
    if (weeklyChallengeString == null) return null;
    try {
      final weeklyChallengeJson = jsonDecode(weeklyChallengeString);
      return WeeklyChallengeEntity.fromJson(weeklyChallengeJson);
    } catch (e) {
      throw Exception("Unable to format Json");
    }
  }

  Future<void> deleteDailyChallenge() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(_dailyChallengeKey);
  }

  Future<void> deleteWeeklyChallenge() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(_weeklyChallengeKey);
  }
}
