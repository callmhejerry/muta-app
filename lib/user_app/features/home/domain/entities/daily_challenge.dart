import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';

part 'daily_challenge.freezed.dart';
part 'daily_challenge.g.dart';

@freezed
abstract class ChallengeTaskEntity with _$ChallengeTaskEntity {
  const factory ChallengeTaskEntity({
    required String buttonTitle,
    required String title,
    required String id,
    required ChallengeTaskEntityStatus status,
  }) = _ChallengeTaskEntity;

  factory ChallengeTaskEntity.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTaskEntityFromJson(json);
}

@freezed
abstract class DailyChallengeEntity with _$DailyChallengeEntity {
  const factory DailyChallengeEntity({
    required DateTime date,
    required int streak,
    required String title,
    required String goal,
    required int durationInMinutes,
    required String difficulty,
    required List<ChallengeTaskEntity> tasks,
    required ChallengeStatus challengeStatus,
    required String id,
  }) = _DailyChallengeEntity;

  factory DailyChallengeEntity.fromJson(Map<String, dynamic> json) =>
      _$DailyChallengeEntityFromJson(json);

  const DailyChallengeEntity._();

  static DailyChallengeEntity sample = DailyChallengeEntity(
    date: DateTime.now(),
    difficulty: "Hard",
    id: "12345",
    durationInMinutes: 1,
    goal: "Complete 25-Min Core Burner workout + log your weight",
    streak: 7,
    title: "Bulgarian Lunges",
    tasks: const [
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        id: "1234",
        status: ChallengeTaskEntityStatus.none,
        title: 'Drink water for 10 mins',
      ),
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        title: 'Take 5 mins nap',
        status: ChallengeTaskEntityStatus.none,
        id: '1234',
      ),
    ],
    challengeStatus: ChallengeStatus.notStarted,
  );
}

enum ChallengeTaskEntityStatus {
  done,
  notDone,
  loading,
  none;

  String toJson() => name;

  static ChallengeTaskEntityStatus fromJson(String jsonString) {
    return ChallengeTaskEntityStatus.values.firstWhere(
      (e) => e.name == jsonString,
      orElse: () => ChallengeTaskEntityStatus.none,
    );
  }
}
