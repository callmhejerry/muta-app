import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';

import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

class WeeklyChallengeBloc extends Cubit<WeeklyChallengeBlocState> {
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
        weeklyChallengeEntity: state.weeklyChallengeEntity?.copyWith(
          tasks: updatedTasks,
        ),
      ),
    );
  }

  final IChallengeRepository challengeRepository;
  late final StreamSubscription<WeeklyChallengeEntity> _streamSubscription;
  WeeklyChallengeBloc({required this.challengeRepository})
    : super(
        WeeklyChallengeBlocState(
          challengeStatus: null,
          tasks: null,
          startChallengeStatus: StateStatus.initial,
          stateStatus: StateStatus.initial,
          weeklyChallengeEntity: null,
        ),
      ) {
    _streamSubscription = challengeRepository.weeklyChallengeUpdated.listen((
      weeklyChallenge,
    ) {
      if (isClosed) return;
      emit(
        state.copyWith(
          weeklyChallengeEntity: weeklyChallenge,
          challengeStatus: weeklyChallenge.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: state.tasks,
        ),
      );
    });
  }

  Future<void> getChallengeResult({required String challengeId}) async {
    if (state.stateStatus == StateStatus.loading) return;
    if (state.weeklyChallengeEntity == null) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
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
          stateStatus: StateStatus.success,
          tasks: tasks,
          challengeStatus: result.status == "completed"
              ? ChallengeStatus.completed
              : ChallengeStatus.notStarted,
          weeklyChallengeEntity: state.weeklyChallengeEntity!.copyWith(
            streak: result.weeklyStreak,
            tasks: tasks,
          ),
        ),
      );
      checkIfAllTaskIsCompleted(() {}, updateStreak: false);
    } catch (_) {
      emit(state.copyWith(stateStatus: StateStatus.initial));
    }
  }

  void reset() {
    emit(state.copyWith(challengeStatus: ChallengeStatus.notStarted));
  }

  Future<void> getWeeklyChallenge() async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));

      final weeklyChallengeFromBackend = await challengeRepository
          .getWeeklyChallengeEntity();
      emit(
        state.copyWith(
          weeklyChallengeEntity: weeklyChallengeFromBackend,
          challengeStatus: weeklyChallengeFromBackend?.challengeStatus,
          stateStatus: StateStatus.success,
          tasks: state.tasks,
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
          weeklyChallengeEntity: state.weeklyChallengeEntity?.copyWith(
            tasks: updatedTasks,
          ),
          challengeStatus: ChallengeStatus.ended,
        ),
      );
    }
  }

  Future<void> startChallenge() async {
    if (state.weeklyChallengeEntity == null) return;
    if (state.challengeStatus != ChallengeStatus.notStarted) return;
    try {
      emit(state.copyWith(challengeStatus: ChallengeStatus.started));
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
      final challengeId = state.weeklyChallengeEntity?.id;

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
        weeklyChallengeEntity: state.weeklyChallengeEntity?.copyWith(
          streak: (state.weeklyChallengeEntity?.streak ?? 0) + 1,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _streamSubscription.cancel();
    await super.close();
  }
}
