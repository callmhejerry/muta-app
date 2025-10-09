import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';
import 'package:muta_app/features/workout_plans/entities/daily_workout_plan_entity.dart';

import 'package:muta_app/features/workout_plans/presentation/screen/workout_progress_session_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_session_initial_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_session_resting_screen.dart';

class WorkoutDisplayScreen extends StatelessWidget {
  final void Function(DailyWorkoutPlanEntity)? onWorkoutCompleted;
  const WorkoutDisplayScreen({super.key, this.onWorkoutCompleted});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<WorkoutSessionBloc, WorkoutSessionState>(
        listener: (context, state) {
          if (state is WorkoutSessionCompletedState) {
            if (onWorkoutCompleted != null) {
              onWorkoutCompleted!(state.workoutPlanEntity);
            }
          }
        },
        builder: (context, state) {
          if (state is WorkoutSessionInProgressState) {
            return WorkoutSessionProgressScreen(state: state);
          }
          if (state is WorkoutSessionRestingState) {
            return WorkoutSessionRestingScreen(state: state);
          }
          if (state is WorkoutSessionInitialState) {
            return WorkoutSessionInitialScreen(state: state);
          }
          if (state is WorkoutSessionCompletedState) {
            context.pop();
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
