import 'dart:async';

import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/entities/challenge_task_state.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class WeeklyChallengeBlocState {
  final WeeklyChallengeEntity? weeklyChallengeEntity;
  final StateStatus stateStatus;
  final ChallengeStatus? challengeStatus;
  final Timer? timer;
  final List<ChallengeTaskState>? tasks;

  WeeklyChallengeBlocState({
    required this.challengeStatus,
    required this.tasks,
    required this.timer,
    required this.stateStatus,
    required this.weeklyChallengeEntity,
  });

  WeeklyChallengeBlocState copyWith({
    WeeklyChallengeEntity? weeklyChallengeEntity,
    ChallengeStatus? challengeStatus,
    Timer? timer,
    List<ChallengeTaskState>? tasks,
    StateStatus? stateStatus,
  }) {
    return WeeklyChallengeBlocState(
      challengeStatus: challengeStatus ?? this.challengeStatus,
      tasks: tasks ?? this.tasks,
      stateStatus: stateStatus ?? this.stateStatus,
      timer: timer ?? this.timer,
      weeklyChallengeEntity:
          weeklyChallengeEntity ?? this.weeklyChallengeEntity,
    );
  }
}
