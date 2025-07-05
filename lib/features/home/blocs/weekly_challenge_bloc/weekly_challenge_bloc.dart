import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc_state.dart';
import 'package:muta_app/features/home/data/repository/challenge_repository.dart';
import 'package:muta_app/features/home/entities/challenge_task_state.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class WeeklyChallengeBloc extends Cubit<WeeklyChallengeBlocState> {
  final ChallengeRepository challengeRepository;
  WeeklyChallengeBloc({required this.challengeRepository})
    : super(
        WeeklyChallengeBlocState(
          challengeStatus: null,
          tasks: null,
          timer: null,
          stateStatus: StateStatus.initial,
          weeklyChallengeEntity: null,
        ),
      );

  List<ChallengeTaskState> convertToChallengeTaskEntity(
    WeeklyChallengeEntity weeklyChallenge,
  ) {
    return weeklyChallenge.tasks.map((t) {
      return ChallengeTaskState(
        title: t.title,
        buttonLabel: t.buttonTitle,
        status: switch (weeklyChallenge.challengeStatus) {
          ChallengeStatus.completed => ChallengeTaskEntityStatus.done,
          ChallengeStatus.ended => ChallengeTaskEntityStatus.notDone,
          _ => ChallengeTaskEntityStatus.none,
        },
      );
    }).toList();
  }

  void reset() {
    emit(
      state.copyWith(challengeStatus: ChallengeStatus.notStarted, timer: null),
    );
  }

  Future<void> getWeeklyChallenge() async {
    if (state.stateStatus == StateStatus.loading) return;
    WeeklyChallengeEntity? weeklyChallengeFromLocalStorage;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));

      weeklyChallengeFromLocalStorage =
          await challengeRepository.getWeeklyChallengeFromLocalStorage();

      if (weeklyChallengeFromLocalStorage != null) {
        emit(
          state.copyWith(
            weeklyChallengeEntity: weeklyChallengeFromLocalStorage,
            challengeStatus: weeklyChallengeFromLocalStorage.challengeStatus,
            timer: null,

            tasks: convertToChallengeTaskEntity(
              weeklyChallengeFromLocalStorage,
            ),
          ),
        );
      }
      // TODO: GET WEEKLY CHALLENGE FROM BACKEND
      final weeklyChallengeFromBackend = WeeklyChallengeEntity.sample;
      emit(
        state.copyWith(
          weeklyChallengeEntity: weeklyChallengeFromBackend,
          stateStatus: StateStatus.success,
          challengeStatus: weeklyChallengeFromBackend.challengeStatus,
          timer: null,
          tasks: convertToChallengeTaskEntity(weeklyChallengeFromBackend),
        ),
      );
    } catch (e) {}
  }

  void endChallege() {
    if (state.challengeStatus == ChallengeStatus.started) {
      emit(
        state.copyWith(
          challengeStatus: ChallengeStatus.ended,
          timer: state.timer?..cancel(),
        ),
      );
    }
  }

  void startChallenge() {
    if (state.weeklyChallengeEntity == null) return;
    if (state.challengeStatus != ChallengeStatus.notStarted) return;
    final timer = Timer(
      Duration(minutes: state.weeklyChallengeEntity!.durationInMinutes),
      () {
        if (isClosed) return;
        endChallege();
      },
    );
    emit(
      state.copyWith(timer: timer, challengeStatus: ChallengeStatus.started),
    );
  }

  void completeChallenge() {
    emit(
      state.copyWith(
        timer: state.timer?..cancel(),
        challengeStatus: ChallengeStatus.completed,
      ),
    );
  }
}
