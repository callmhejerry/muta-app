import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_session_bloc/workout_session_state.dart';

import 'package:muta_app/features/workout_plans/presentation/screen/workout_progress_session_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_session_initial_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_session_resting_screen.dart';

class WorkoutDisplayScreen extends StatelessWidget {
  const WorkoutDisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WorkoutSessionBloc, WorkoutSessionState>(
        builder: (context, state) {
          if (state is WorkoutSessionInProgressState) {
            return WorkoutSessionProgressScreen(state: state);
          }
          if (state is WorkoutSessionRestingState) {
            return WorkoutSessionRestingScreen(state: state);
          }
          return WorkoutSessionInitialScreen(state: state);
        },
      ),
    );
  }
}
