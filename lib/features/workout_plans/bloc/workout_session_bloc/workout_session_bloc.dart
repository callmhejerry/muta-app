import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/widgets/rate_bottom_sheet.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/router.dart';

class WorkoutSessionBloc extends Cubit<WorkoutSessionState> {
  WorkoutSessionBloc({required DailyWorkoutPlanEntity dailyWorkoutPlan})
    : super(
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
        currentIndex: state.currentIndex,
        instructionType: state.instructionType,
        workoutPlanEntity: state.workoutPlanEntity,
      ),
    );
  }

  void toRestingState() {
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
      final context = AppRouter.rootNavigatorKey.currentContext;
      if (context != null) {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return RateBottomSheet(type: "plan", onSubmit: () {});
          },
        );
      }
    }
  }
}
