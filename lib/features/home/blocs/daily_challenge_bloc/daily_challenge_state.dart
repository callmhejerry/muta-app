import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/home/entities/challenge_task_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';

enum ChallengeStatus {
  started,
  completed,
  notStarted,
  ended;

  String toJson() =>
      name; // 'name' property gives the string representation of the enum value

  // Static method to create an enum value from a String (for JSON deserialization)
  static ChallengeStatus fromJson(String jsonString) {
    return ChallengeStatus.values.firstWhere(
      (e) => e.name == jsonString,
      orElse:
          () =>
              ChallengeStatus
                  .notStarted, // Provide a default or throw an error if not found
    );
  }
}

class DailyChallengeBlocState {
  final DailyChallengeEntity? dailyChallengeEntity;
  final StateStatus stateStatus;
  final ChallengeStatus? challengeStatus;
  final List<ChallengeTaskState>? tasks;

  DailyChallengeBlocState({
    required this.challengeStatus,
    required this.tasks,

    required this.stateStatus,
    required this.dailyChallengeEntity,
  });

  DailyChallengeBlocState copyWith({
    ChallengeStatus? challengeStatus,
    DailyChallengeEntity? dailyChallengeEntity,

    List<ChallengeTaskState>? tasks,
    StateStatus? stateStatus,
  }) {
    return DailyChallengeBlocState(
      challengeStatus: challengeStatus ?? this.challengeStatus,
      tasks: tasks ?? this.tasks,

      stateStatus: stateStatus ?? this.stateStatus,
      dailyChallengeEntity: dailyChallengeEntity ?? this.dailyChallengeEntity,
    );
  }
}
