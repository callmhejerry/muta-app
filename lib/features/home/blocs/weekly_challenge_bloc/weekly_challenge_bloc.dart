import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc_state.dart';
import 'package:muta_app/features/home/data/repository/challenge_repository.dart';

import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class WeeklyChallengeBloc extends Cubit<WeeklyChallengeBlocState> {
  final ChallengeRepository challengeRepository;
  WeeklyChallengeBloc({required this.challengeRepository})
    : super(
        WeeklyChallengeBlocState(
          challengeStatus: null,
          tasks: null,
          startChallengeStatus: StateStatus.initial,
          stateStatus: StateStatus.initial,
          weeklyChallengeEntity: null,
        ),
      );

  Future<void> getChallengeResult({required String challengeId}) async {
    if (state.stateStatus == StateStatus.loading) return;
    if (state.weeklyChallengeEntity == null) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final result = await challengeRepository.getChallengeResult(
        challengeId: challengeId,
      );
      final tasks =
          result.tasks
              .map(
                (t) => ChallengeTaskEntity(
                  buttonTitle: t.buttonLabel,
                  title: t.title,
                  id: t.id,
                  status:
                      t.status == "completed"
                          ? ChallengeTaskEntityStatus.done
                          : ChallengeTaskEntityStatus.none,
                ),
              )
              .toList();
      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          tasks: tasks,
          weeklyChallengeEntity: state.weeklyChallengeEntity!.copyWith(
            streak: result.streak,
            tasks: tasks,
          ),
        ),
      );
      checkIfAllTaskIsCompleted(() {});
    } catch (_) {
      emit(state.copyWith(stateStatus: StateStatus.initial));
    }
  }

  void reset() {
    emit(state.copyWith(challengeStatus: ChallengeStatus.notStarted));
  }

  Future<void> getWeeklyChallenge() async {
    if (state.stateStatus == StateStatus.loading) return;
    WeeklyChallengeEntity? weeklyChallengeFromLocal;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      // get from the local storage
      weeklyChallengeFromLocal =
          await challengeRepository.getWeeklyChallengeFromLocalStorage();

      if (weeklyChallengeFromLocal != null) {
        emit(
          state.copyWith(
            weeklyChallengeEntity: weeklyChallengeFromLocal,
            challengeStatus: weeklyChallengeFromLocal.challengeStatus,
            tasks: weeklyChallengeFromLocal.tasks,
          ),
        );
      }
      final weeklyChallengeFromBackend =
          await challengeRepository.getWeeklyChallengeEntity();
      emit(
        state.copyWith(
          weeklyChallengeEntity: weeklyChallengeFromBackend,
          challengeStatus: weeklyChallengeFromBackend?.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: weeklyChallengeFromBackend?.tasks,
        ),
      );
      checkIfAllTaskIsCompleted(() {});
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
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

  Future<void> startChallenge() async {
    if (state.weeklyChallengeEntity == null) return;
    if (state.challengeStatus != ChallengeStatus.notStarted) return;
    try {
      emit(state.copyWith(startChallengeStatus: StateStatus.loading));

      await challengeRepository.joinChallenge(
        challengeId: state.weeklyChallengeEntity!.id,
      );

      emit(
        state.copyWith(
          challengeStatus: ChallengeStatus.started,
          startChallengeStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(startChallengeStatus: StateStatus.error));
    }
  }

  void checkIfAllTaskIsCompleted(VoidCallback onCompleted) {
    if (state.tasks == null) return;
    bool isAllTaskComplete = true;
    for (var task in state.tasks!) {
      isAllTaskComplete =
          isAllTaskComplete && (task.status == ChallengeTaskEntityStatus.done);
    }
    if (isAllTaskComplete) {
      completeChallenge();
      onCompleted();
    }
  }

  void markTaskAsCompleted({
    required ChallengeTaskEntity task,
    required VoidCallback onCompleted,
  }) async {
    if (task.status == ChallengeTaskEntityStatus.loading) return;
    try {
      task.changeStatus(ChallengeTaskEntityStatus.loading);
      emit(state);
      final taskId = task.id;
      final challengeId = state.weeklyChallengeEntity?.id;

      if (challengeId == null) {
        task.changeStatus(ChallengeTaskEntityStatus.none);
        return;
      }

      await challengeRepository.markChallengeTaskAsComplete(
        taskId: taskId,
        challengeId: challengeId,
      );

      task.changeStatus(ChallengeTaskEntityStatus.done);
      emit(state);
      checkIfAllTaskIsCompleted(onCompleted);
    } catch (e) {
      showErrorMessage(e.toString());
      task.changeStatus(ChallengeTaskEntityStatus.none);
      emit(state);
    }
  }

  void completeChallenge() {
    emit(
      state.copyWith(
        challengeStatus: ChallengeStatus.completed,
        weeklyChallengeEntity: state.weeklyChallengeEntity?.copyWith(
          streak: (state.weeklyChallengeEntity?.streak ?? 0) + 1,
        ),
      ),
    );
  }
}
