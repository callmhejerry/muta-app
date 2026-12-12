import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';

import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

class DailyChallengeBloc extends Cubit<DailyChallengeBlocState> {
  final IChallengeRepository challengeRepository;
  late final StreamSubscription<DailyChallengeEntity> _streamSubscription;
  DailyChallengeBloc({required this.challengeRepository})
    : super(
        DailyChallengeBlocState(
          challengeStatus: null,
          tasks: null,
          startChallengeStatus: StateStatus.initial,
          challengeResultStatus: .initial,
          stateStatus: StateStatus.initial,
          dailyChallengeEntity: null,
        ),
      ) {
    _streamSubscription = challengeRepository.dailyChallengeUpdated.listen((
      dailyChallenge,
    ) {
      if (isClosed) return;
      emit(
        state.copyWith(
          dailyChallengeEntity: dailyChallenge,
          challengeStatus: dailyChallenge.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: dailyChallenge.tasks,
        ),
      );
      getChallengeResult(challengeId: dailyChallenge.id);
    });
  }

  void _updateTaskStatus(String taskId, ChallengeTaskEntityStatus newStatus) {
    if (state.tasks == null) return;
    final updatedTasks = state.tasks!.map((task) {
      if (task.id == taskId) {
        return task.copyWith(status: newStatus);
      }
      return task;
    }).toList();
    emit(
      state.copyWith(
        tasks: updatedTasks,
        dailyChallengeEntity: state.dailyChallengeEntity?.copyWith(
          tasks: updatedTasks,
        ),
      ),
    );
  }

  Future<void> getChallengeResult({required String challengeId}) async {
    if (state.challengeResultStatus == StateStatus.loading) return;
    if (state.dailyChallengeEntity == null) return;

    try {
      emit(state.copyWith(challengeResultStatus: StateStatus.loading));
      final result = await challengeRepository.getChallengeResult(
        challengeId: challengeId,
      );
      final tasks = result.tasks
          .map(
            (t) => ChallengeTaskEntity(
              buttonTitle: t.buttonLabel,
              title: t.title,
              id: t.id,
              status: t.status == "completed"
                  ? ChallengeTaskEntityStatus.done
                  : ChallengeTaskEntityStatus.none,
            ),
          )
          .toList();
      emit(
        state.copyWith(
          challengeResultStatus: .success,
          tasks: tasks,
          challengeStatus: result.status == 'completed'
              ? ChallengeStatus.completed
              : ChallengeStatus.notStarted,
          dailyChallengeEntity: state.dailyChallengeEntity!.copyWith(
            streak: result.dailyStreak,
            tasks: tasks,
          ),
        ),
      );
      checkIfAllTaskIsCompleted(() {}, updateStreak: false);
    } catch (e) {
      emit(state.copyWith(challengeResultStatus: .error));
    }
  }

  List<ChallengeTaskEntity> convertTasksToChallengeTaskEntity(
    DailyChallengeEntity dailyChallenge,
  ) {
    return dailyChallenge.tasks;
  }

  void reset() {
    emit(state.copyWith(challengeStatus: ChallengeStatus.notStarted));
  }

  Future<void> getDailyChallenge() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final dailyChallengeFromBackend = await challengeRepository
          .getDailyChallengeEntity();
      emit(
        state.copyWith(
          dailyChallengeEntity: dailyChallengeFromBackend,
          challengeStatus: dailyChallengeFromBackend?.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: dailyChallengeFromBackend?.tasks,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  void endChallege() {
    if (state.tasks == null) return;
    if (state.challengeStatus == ChallengeStatus.started) {
      final updatedTasks = state.tasks!
          .map(
            (task) => task.copyWith(status: ChallengeTaskEntityStatus.notDone),
          )
          .toList();
      emit(
        state.copyWith(
          tasks: updatedTasks,
          dailyChallengeEntity: state.dailyChallengeEntity?.copyWith(
            tasks: updatedTasks,
          ),
          challengeStatus: ChallengeStatus.ended,
        ),
      );
    }
  }

  Future<void> startChallenge() async {
    if (state.dailyChallengeEntity == null) return;
    if (state.challengeStatus != ChallengeStatus.notStarted) return;
    try {
      // emit(state.copyWith(startChallengeStatus: StateStatus.loading));

      // await challengeRepository.joinChallenge(
      //   challengeId: state.dailyChallengeEntity!.id,
      // );

      emit(
        state.copyWith(
          challengeStatus: ChallengeStatus.started,
          startChallengeStatus: StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(state.copyWith(startChallengeStatus: StateStatus.error));
    }
  }

  void checkIfAllTaskIsCompleted(
    VoidCallback onCompleted, {
    bool updateStreak = true,
  }) {
    if (state.tasks == null) return;
    bool isAllTaskComplete = true;
    for (var task in state.tasks!) {
      isAllTaskComplete =
          isAllTaskComplete && (task.status == ChallengeTaskEntityStatus.done);
    }
    if (isAllTaskComplete) {
      if (updateStreak) completeChallenge();
      onCompleted();
    }
  }

  void markTaskAsCompleted({
    required ChallengeTaskEntity task,
    required VoidCallback onCompleted,
  }) async {
    if (task.status == ChallengeTaskEntityStatus.loading) return;
    try {
      _updateTaskStatus(task.id, ChallengeTaskEntityStatus.loading);
      final taskId = task.id;
      final challengeId = state.dailyChallengeEntity?.id;

      if (challengeId == null) {
        _updateTaskStatus(task.id, ChallengeTaskEntityStatus.none);
        return;
      }

      await challengeRepository.markChallengeTaskAsComplete(
        taskId: taskId,
        challengeId: challengeId,
      );

      _updateTaskStatus(task.id, ChallengeTaskEntityStatus.done);
      checkIfAllTaskIsCompleted(onCompleted);
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      _updateTaskStatus(task.id, ChallengeTaskEntityStatus.none);
    }
  }

  void completeChallenge() {
    emit(
      state.copyWith(
        challengeStatus: ChallengeStatus.completed,
        dailyChallengeEntity: state.dailyChallengeEntity?.copyWith(
          streak: (state.dailyChallengeEntity?.streak ?? 0) + 1,
        ),
      ),
    );
    if (state.dailyChallengeEntity != null) {
      challengeRepository.saveDailyChallengeToLocalStorage(
        dailyChallenge: state.dailyChallengeEntity!.copyWith(
          tasks: state.tasks ?? [],
          streak: (state.dailyChallengeEntity?.streak ?? 0) + 1,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _streamSubscription.cancel();
    return super.close();
  }
}
