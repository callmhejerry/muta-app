import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/data/repository/challenge_repository.dart';
import 'package:muta_app/features/home/entities/challenge_task_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';

class DailyChallengeBloc extends Cubit<DailyChallengeBlocState> {
  final ChallengeRepository challengeRepository;
  DailyChallengeBloc({required this.challengeRepository})
    : super(
        DailyChallengeBlocState(
          challengeStatus: null,
          tasks: null,

          stateStatus: StateStatus.initial,
          dailyChallengeEntity: null,
        ),
      );

  List<ChallengeTaskState> convertTasksToChallengeTaskEntity(
    DailyChallengeEntity dailyChallenge,
  ) {
    return dailyChallenge.tasks
        .map(
          (t) => ChallengeTaskState(
            title: t.title,
            buttonLabel: t.buttonTitle,
            status: switch (dailyChallenge.challengeStatus) {
              ChallengeStatus.completed => ChallengeTaskEntityStatus.done,
              ChallengeStatus.ended => ChallengeTaskEntityStatus.notDone,
              _ => ChallengeTaskEntityStatus.none,
            },
          ),
        )
        .toList();
  }

  void reset() {
    emit(state.copyWith(challengeStatus: ChallengeStatus.notStarted));
  }

  Future<void> getDailyChallenge() async {
    if (state.stateStatus == StateStatus.loading) return;
    DailyChallengeEntity? dailyChallengeFromLocal;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      // get from the local storage
      dailyChallengeFromLocal =
          await challengeRepository.getDailyChallengeFromLocalStorage();

      if (dailyChallengeFromLocal != null) {
        // convert to tasks state
        final tasks = convertTasksToChallengeTaskEntity(
          dailyChallengeFromLocal,
        );
        emit(
          state.copyWith(
            dailyChallengeEntity: dailyChallengeFromLocal,
            challengeStatus: dailyChallengeFromLocal.challengeStatus,
            tasks: tasks,
          ),
        );
      }
      final dailyChallengeFromBackend =
          await challengeRepository.getDailyChallengeEntity();
      emit(
        state.copyWith(
          dailyChallengeEntity: dailyChallengeFromBackend,
          challengeStatus: dailyChallengeFromBackend.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: convertTasksToChallengeTaskEntity(dailyChallengeFromBackend),
        ),
      );
    } catch (e) {}
  }

  void endChallege() {
    if (state.tasks == null) return;
    if (state.challengeStatus == ChallengeStatus.started) {
      for (var task in state.tasks!) {
        task.changeStatus(ChallengeTaskEntityStatus.notDone);
      }
      emit(state.copyWith(challengeStatus: ChallengeStatus.ended));
    }
  }

  void startChallenge() {
    if (state.dailyChallengeEntity == null) return;
    if (state.challengeStatus != ChallengeStatus.notStarted) return;

    emit(state.copyWith(challengeStatus: ChallengeStatus.started));
  }

  void completeChallenge() {
    emit(state.copyWith(challengeStatus: ChallengeStatus.completed));
  }
}
