import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';

import 'package:muta_app/user_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';

class WorkoutSessionBloc extends Cubit<WorkoutSessionState> {
  final IWorkoutPlanRepository workoutPlanRepository;
  final String workoutPlanId;

  WorkoutSessionBloc({
    required DailyWorkoutPlanEntity dailyWorkoutPlan,
    required this.workoutPlanRepository,
    required this.workoutPlanId,
  }) : super(
         WorkoutSessionInitialState(
           currentIndex: 0,
           instructionType: WorkoutExerciseInstructionType.animation,
           workoutPlanEntity: dailyWorkoutPlan,
         ),
       );

  void switchInstructionType(WorkoutExerciseInstructionType type) {
    switch (state) {
      case WorkoutSessionRestingState _:
        emit(
          (state as WorkoutSessionRestingState).copyWith(instructionType: type),
        );
        break;
      case WorkoutSessionInProgressState _:
        emit(
          (state as WorkoutSessionInProgressState).copyWith(
            instructionType: type,
          ),
        );
        break;
      default:
        break;
    }
  }

  void nextExcercise() {
    emit(
      WorkoutSessionInProgressState(
        stateStatus: StateStatus.initial,
        currentIndex: state.currentIndex,
        instructionType: state.instructionType,
        workoutPlanEntity: state.workoutPlanEntity,
      ),
    );
  }

  void prevExercise() {
    if (state.currentIndex > 0) {
      final int prevIndex = state.currentIndex - 1;
      emit(
        WorkoutSessionInProgressState(
          currentIndex: prevIndex,
          stateStatus: StateStatus.initial,
          workoutPlanEntity: state.workoutPlanEntity,
          instructionType: state.instructionType,
        ),
      );
    }
  }

  Future<void> toRestingState() async {
    if (state.currentIndex < state.workoutPlanEntity.exercises.length - 1) {
      final int nextIndex = state.currentIndex + 1;
      emit(
        WorkoutSessionRestingState(
          currentIndex: nextIndex,
          workoutPlanEntity: state.workoutPlanEntity,
          instructionType: state.instructionType,
        ),
      );
    } else {
      markDailyWorkoutAsDone();
    }
  }

  Future<void> markDailyWorkoutAsDone() async {
    if (state is WorkoutSessionInProgressState) {
      final state = this.state as WorkoutSessionInProgressState;
      if (state.stateStatus == StateStatus.loading) return;
      try {
        emit(state.copyWith(stateStatus: StateStatus.loading));
        await workoutPlanRepository.markWorkoutPlanDayAsCompleted(
          workoutPlanId: workoutPlanId,
          dailyWorkoutPlanId: state.workoutPlanEntity.id,
        );
        emit(state.copyWith(stateStatus: StateStatus.initial));

        final updatedExercises = state.workoutPlanEntity.exercises
            .map((ex) => ex.copyWith(isCompleted: true))
            .toList();
        final updatedPlan = state.workoutPlanEntity.copyWith(
          exercises: updatedExercises,
        );

        showSuccessMessage("Successfully completed your daily workout");
        emit(
          WorkoutSessionCompletedState(
            currentIndex: state.currentIndex,
            instructionType: state.instructionType,
            workoutPlanEntity: updatedPlan,
          ),
        );
      } catch (e, stackTrace) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
        emit(state.copyWith(error: e, errorMessage: e.toString()));
      }
    }
  }
}
