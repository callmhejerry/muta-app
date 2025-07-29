import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

import 'workout_details_bloc_state.dart';

class WorkoutDetailsBloc extends Cubit<WorkoutDetailsBlocState> {
  WorkoutDetailsBloc({required WorkoutPlanEntity workoutPlan})
    : super(
        WorkoutDetailsBlocState(
          workoutPlanEntity: workoutPlan,
          workoutPlanDays: workoutPlan.dailyWorkoutPlan,
          currentDayIndex: 0,
          stateStatus: StateStatus.initial,
        ),
      );

  void selectWorkoutDay({required int index}) {
    emit(state.copyWith(selectedDayIndex: index));
  }
}
