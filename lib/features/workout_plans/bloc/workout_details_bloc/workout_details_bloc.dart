import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/workout_plans/data/repository/i_workout_plan_repository.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

import 'workout_details_bloc_state.dart';

class WorkoutDetailsBloc extends Cubit<WorkoutDetailsBlocState> {
  final IWorkoutPlanRepository workoutPlanRepository;

  WorkoutDetailsBloc({
    required WorkoutPlanEntity workoutPlan,
    required this.workoutPlanRepository,
  }) : super(
         WorkoutDetailsBlocState(
           workoutPlanEntity: workoutPlan,
           workoutPlanDays: workoutPlan.dailyWorkoutPlan,
           currentDayIndex: 0,
           selectedDayIndex: 0,
           workoutPlanStatus: WorkoutPlanStatus.initial,
           stateStatus: StateStatus.initial,
         ),
       );

  Future<void> getWorkoutPlanState() async {
    if (state.stateStatus == StateStatus.loading) return;
    emit(state.copyWith(stateStatus: StateStatus.loading));
    try {
      final response = await workoutPlanRepository.getWorkoutPlanProgress(
        workoutPlanId: state.workoutPlanEntity.id,
      );

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          currentDayIndex: response.currentDay - 1,
          selectedDayIndex: response.currentDay - 1,
          workoutPlanDays: response.progress,
          workoutPlanEntity: response.workoutPlanEntity,
          workoutPlanStatus: convertStringToWorkoutPlanStatus(response.status),
        ),
      );
    } on AppException catch (e) {
      if (e.statusCode == 400) {
        emit(
          state.copyWith(
            stateStatus: StateStatus.success,
            workoutPlanStatus: WorkoutPlanStatus.notStarted,
          ),
        );
        return;
      }
      emit(state.copyWith(stateStatus: StateStatus.error));
      showErrorMessage(e.message);
    } catch (e) {
      emit(state.copyWith(stateStatus: StateStatus.error));
      showErrorMessage(e.toString());
    }
  }

  Future<void> joinWorkoutPlan() async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final result = await workoutPlanRepository.startWorkoutPlan(
        workoutPlanId: state.workoutPlanEntity.id,
      );

      emit(
        state.copyWith(
          currentDayIndex: result.currentDay - 1,
          selectedDayIndex: result.currentDay - 1,
          stateStatus: StateStatus.success,
          workoutPlanDays: result.progress,
          workoutPlanEntity: result.workoutPlanEntity,
          workoutPlanStatus: convertStringToWorkoutPlanStatus(result.status),
        ),
      );
    } catch (e) {
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  void selectWorkoutDay({required int index}) {
    emit(state.copyWith(selectedDayIndex: index));
  }

  WorkoutPlanStatus convertStringToWorkoutPlanStatus(String status) {
    switch (status) {
      case 'not_started':
        return WorkoutPlanStatus.notStarted;
      case 'in_progress':
        return WorkoutPlanStatus.inProgress;
      case 'completed':
        return WorkoutPlanStatus.completed;
      default:
        return WorkoutPlanStatus.notStarted;
    }
  }
}
