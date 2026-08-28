import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';

class WeeklyChallengeBlocState {
  final WeeklyChallengeEntity? weeklyChallengeEntity;
  final StateStatus stateStatus;
  final ChallengeStatus? challengeStatus;
  final List<ChallengeTaskEntity>? tasks;
  final StateStatus startChallengeStatus;

  WeeklyChallengeBlocState({
    required this.challengeStatus,
    required this.tasks,
    required this.startChallengeStatus,
    required this.stateStatus,
    required this.weeklyChallengeEntity,
  });

  WeeklyChallengeBlocState copyWith({
    ChallengeStatus? challengeStatus,
    WeeklyChallengeEntity? weeklyChallengeEntity,
    List<ChallengeTaskEntity>? tasks,
    StateStatus? stateStatus,
    StateStatus? startChallengeStatus,
  }) {
    return WeeklyChallengeBlocState(
      challengeStatus: challengeStatus ?? this.challengeStatus,
      tasks: tasks ?? this.tasks,
      startChallengeStatus: startChallengeStatus ?? this.startChallengeStatus,
      stateStatus: stateStatus ?? this.stateStatus,
      weeklyChallengeEntity:
          weeklyChallengeEntity ?? this.weeklyChallengeEntity,
    );
  }
}
