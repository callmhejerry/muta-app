import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/stop_plan_dialog.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';

import 'package:muta_app/features/diet/data/repository/i_diet_repository.dart';
import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietPlanBloc extends Cubit<DietPlanBlocState> {
  final IDietRepository dietRepository;
  DietPlanBloc({required DietPlanEntity dietPlan, required this.dietRepository})
    : super(
        DietPlanBlocWithMealPlanState(
          dietPlanEntity: dietPlan,
          mealPlans: convertWeeklyMealBreakdown(dietPlan.organizedMealPlans),
          status: DietPlanStatus.notStarted,
          currentWeekIndex: 0,
        ),
      );

  static List<WeeklyBreakDown> convertWeeklyMealBreakdown(
    List<List<DailyMealBreakdownEntity>> meals,
  ) {
    if (meals.length > 7) {
      final weeklyBreakdown = <WeeklyBreakDown>[];

      for (int i = 0, wc = 1; i < meals.length; i += 7, wc++) {
        final wm = meals.sublist(
          i,
          i + 7 > meals.length ? meals.length : i + 7,
        );
        weeklyBreakdown.add(WeeklyBreakDown(mealPlans: wm, weekNumber: wc));
      }
      return weeklyBreakdown;
    }
    return [WeeklyBreakDown(mealPlans: meals, weekNumber: 1)];
  }

  Future<void> markMealPlanAsEaten({
    required DailyMealBreakdownEntity mealPlan,
  }) async {
    if (state is DietPlanBlocWithMealPlanState) {
      try {
        if (mealPlan.status != MealPlanStatus.initial) return;

        mealPlan.updateStatus(MealPlanStatus.loading);
        await dietRepository.markMealPlanAsEaten(
          mealPlanId: mealPlan.id,
          dietPlanId: state.dietPlanEntity.id,
        );
        mealPlan.updateStatus(MealPlanStatus.eaten);
      } catch (e) {
        showErrorMessage(e.toString());
        mealPlan.updateStatus(MealPlanStatus.initial);
      }
    }
  }

  void nextWeek() {
    if (state is DietPlanBlocWithMealPlanState) {
      final loadedState = state as DietPlanBlocWithMealPlanState;
      int currentIndex = loadedState.currentWeekIndex;
      if (currentIndex < loadedState.mealPlans.length - 1) {
        emit(loadedState.copyWith(currentWeekIndex: currentIndex + 1));
      }
    }
  }

  void previousWeek() {
    if (state is DietPlanBlocWithMealPlanState) {
      final loadedState = state as DietPlanBlocWithMealPlanState;
      int currentIndex = loadedState.currentWeekIndex;
      if (currentIndex > 0) {
        emit(loadedState.copyWith(currentWeekIndex: currentIndex - 1));
      }
    }
  }

  Future<void> stopPlan({required BuildContext context}) async {
    if (state is DietPlanBlocLoadingState) return;
    final previousState = state;
    try {
      final shouldStop = await showDialog<bool>(
        context: context,
        builder: (context) {
          return StopPlanDialog(plan: 'diet');
        },
      );
      if (shouldStop == false) return;
      emit(DietPlanBlocLoadingState(dietPlanEntity: state.dietPlanEntity));
      await dietRepository.stopADietPlan(dietPlanId: state.dietPlanEntity.id);
      emit(
        DietPlanBlocWithMealPlanState(
          status: DietPlanStatus.started,
          dietPlanEntity: state.dietPlanEntity,
          currentWeekIndex: 0,
          mealPlans: convertWeeklyMealBreakdown(
            state.dietPlanEntity.organizedMealPlans,
          ),
        ),
      );
    } catch (e) {
      showErrorMessage(e.toString());
      emit(previousState);
    }
  }

  Future<void> startPlan() async {
    if (state is DietPlanBlocLoadingState) return;
    final previousState = state;
    try {
      emit(DietPlanBlocLoadingState(dietPlanEntity: state.dietPlanEntity));
      await dietRepository.startADietPlan(dietPlanId: state.dietPlanEntity.id);
      emit(
        DietPlanBlocWithMealPlanState(
          status: DietPlanStatus.started,
          dietPlanEntity: state.dietPlanEntity,
          currentWeekIndex: 0,
          mealPlans: convertWeeklyMealBreakdown(
            state.dietPlanEntity.organizedMealPlans,
          ),
        ),
      );
    } catch (e) {
      showErrorMessage(e.toString());
      emit(previousState);
    }
  }
}
