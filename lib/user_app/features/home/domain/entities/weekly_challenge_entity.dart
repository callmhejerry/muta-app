import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

part 'weekly_challenge_entity.freezed.dart';
part 'weekly_challenge_entity.g.dart';

@freezed
abstract class WeeklyChallengeEntity with _$WeeklyChallengeEntity {
  const factory WeeklyChallengeEntity({
    required String title,
    required int streak,
    required String id,
    required String difficulty,
    required int week,
    required DateTime startDay,
    required DateTime endDay,
    required String goal,
    required int durationInMinutes,
    required List<ChallengeTaskEntity> tasks,
    required ChallengeStatus challengeStatus,
  }) = _WeeklyChallengeEntity;

  factory WeeklyChallengeEntity.fromJson(Map<String, dynamic> json) =>
      _$WeeklyChallengeEntityFromJson(json);

  const WeeklyChallengeEntity._();

  static WeeklyChallengeEntity sample = WeeklyChallengeEntity(
    id: '12345666',
    endDay: DateTime.now().add(const Duration(days: 7)),
    goal:
        "Complete The Workout Hebdomadaire 1 challenge + send a message on forum",
    startDay: DateTime.now(),
    streak: 5,
    title: "Core Workout",
    difficulty: 'Hard',
    week: 43,
    durationInMinutes: 30,
    tasks: const [
      ChallengeTaskEntity(
        id: '1234',
        buttonTitle: "Mark as done",
        title: 'Drink water for 10 mins',
        status: ChallengeTaskEntityStatus.none,
      ),
      ChallengeTaskEntity(
        id: '11234',
        buttonTitle: "Mark as done",
        title: 'Take 5 mins nap',
        status: ChallengeTaskEntityStatus.none,
      ),
    ],
    challengeStatus: ChallengeStatus.notStarted,
  );
}
