import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/rate_bottom_sheet.dart';
import 'package:muta_app/user_app/features/muta_store/presentation/widgets/thank_you_for_rating_bottom_sheet.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/daily_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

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
       ) {
    getWorkoutPlanState();
  }

  Future<void> getWorkoutPlanState() async {
    if (state.stateStatus == StateStatus.loading) return;
    emit(state.copyWith(stateStatus: StateStatus.loading));
    try {
      final response = await workoutPlanRepository.getWorkoutPlanProgress(
        workoutPlanId: state.workoutPlanEntity.id,
      );

      var selectedDay = 0;

      if (response.currentDay > response.progress.length) {
        selectedDay = response.progress.length - 1;
      }

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          currentDayIndex: response.currentDay - 1,
          selectedDayIndex: selectedDay,
          workoutPlanDays: response.progress,
          workoutPlanEntity: response.workoutPlanEntity,
          workoutPlanStatus: convertStringToWorkoutPlanStatus(response.status),
        ),
      );
    } on AppException catch (e, stackTrace) {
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
      showErrorMessage(e.message, error: e, stackTrace: stackTrace);
    } catch (e, stackTrace) {
      emit(state.copyWith(stateStatus: StateStatus.error));
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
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
          currentDayIndex: result.currentDay.clamp(
            0,
            state.workoutPlanDays.length - 1,
          ),
          selectedDayIndex: result.currentDay.clamp(
            0,
            state.workoutPlanDays.length - 1,
          ),
          stateStatus: StateStatus.success,
          workoutPlanDays: result.progress,
          workoutPlanEntity: result.workoutPlanEntity,
          workoutPlanStatus: convertStringToWorkoutPlanStatus(result.status),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  void selectWorkoutDay({required int index}) {
    emit(state.copyWith(selectedDayIndex: index));
  }

  WorkoutPlanStatus convertStringToWorkoutPlanStatus(String status) {
    switch (status) {
      case 'not-started':
        return WorkoutPlanStatus.notStarted;
      case 'in-progress':
        return WorkoutPlanStatus.inProgress;
      case 'completed':
        return WorkoutPlanStatus.completed;
      default:
        return WorkoutPlanStatus.notStarted;
    }
  }

  Future<void> restartWorkoutPlan() async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      await workoutPlanRepository.resetWorkoutPlan(
        workoutPlanId: state.workoutPlanEntity.id,
      );
      emit(state.copyWith(stateStatus: StateStatus.success));
      await getWorkoutPlanState();
    } catch (e) {
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  Future<void> rateWorkoutPlan({required BuildContext context}) async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return RateBottomSheet(
          type: "plan",
          onSubmit: ({required double rating, String? review}) async {
            await workoutPlanRepository.rateWorkoutPlan(
              workoutPlanId: state.workoutPlanEntity.id,
              rating: rating,
              review: review,
            );

            if (context.mounted) {
              context.pop();
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return ThankYouForRatingBottomSheet();
                },
              );
            }
          },
        );
      },
    );
  }

  Future<void> markWorkoutAsComplete(
    DailyWorkoutPlanEntity dayWorkout, {
    required BuildContext context,
  }) async {
    var shouldShowRateWorkoutDialog = true;
    for (var dw in state.workoutPlanDays) {
      if (dw.id == dayWorkout.id) {
        final updatedExercises = dw.exercises
            .map((e) => e.copyWith(isCompleted: true))
            .toList();
        final updatedDw = dw.copyWith(exercises: updatedExercises);
        // Replace in state...
        final currentList = state.workoutPlanEntity.dailyWorkoutPlan.toList();
        final index = currentList.indexWhere((element) => element.id == dw.id);
        if (index != -1) {
          currentList[index] = updatedDw;
          final updatedWorkoutPlan = state.workoutPlanEntity.copyWith(
            dailyWorkoutPlan: currentList,
          );
          emit(state.copyWith(workoutPlanEntity: updatedWorkoutPlan));
        }
      }
      shouldShowRateWorkoutDialog =
          shouldShowRateWorkoutDialog && dw.isCompleted;
    }
    emit(
      state.copyWith(
        currentDayIndex:
            state.currentDayIndex + 1 < state.workoutPlanDays.length
            ? state.currentDayIndex + 1
            : state.currentDayIndex,
      ),
    );
    if (shouldShowRateWorkoutDialog) {
      await rateWorkoutPlan(context: context);
    }
  }
}
