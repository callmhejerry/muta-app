import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/stop_plan_dialog.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';

import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';

class DietPlanBloc extends Cubit<DietPlanBlocState> {
  final IDietRepository dietRepository;
  DietPlanBloc({required DietPlanEntity dietPlan, required this.dietRepository})
    : super(
        DietPlanBlocWithMealPlanState(
          dietPlanEntity: dietPlan,
          status: DietPlanStatus.notStarted,
          currentWeekIndex: 0,
          numberOfDaysCompleted: 0,
          mealPlans: convertWeeklyMealBreakdown(dietPlan.organizedMealPlans),
        ),
      );

  Future<void> getDietMealPlans({required String dietPlanId}) async {
    final prevState = state;
    if (state is DietPlanBlocLoadingState) return;
    try {
      emit(
        DietPlanBlocLoadingState(
          dietPlanEntity: state.dietPlanEntity,
          status: state.status,
          numberOfDaysCompleted: state.numberOfDaysCompleted,
          currentWeekIndex: state.currentWeekIndex,
          mealPlans: state.mealPlans,
        ),
      );

      final mealPlans = await dietRepository.getMealPlans(
        dietPlanId: dietPlanId,
      );

      final meals = mealPlans.mealPlans;

      await scheduleNotificationReminderForDietPlan(
        meals,
        state.dietPlanEntity.planTitle,
      );

      final hasDietPlanEnded = DateTime.now().isAfter(mealPlans.endTime);

      emit(
        DietPlanBlocWithMealPlanState(
          numberOfDaysCompleted: mealPlans.daysCompleted,
          dietPlanEntity: state.dietPlanEntity,
          mealPlans: convertWeeklyMealBreakdown(meals),
          status: hasDietPlanEnded
              ? DietPlanStatus.completed
              : convertfromSeverStatus(mealPlans.status),
          currentWeekIndex: getWeekNumberWithinPlan(
            mealPlans.startTime,
            mealPlans.endTime,
            DateTime.now(),
          ),
        ),
      );
    } catch (e, stackTrace) {
      if (e is AppException && e.statusCode == 400) {
        emit(prevState);
      } else {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
        emit(
          DietPlanBlocFailedState(
            numberOfDaysCompleted: state.numberOfDaysCompleted,
            dietPlanEntity: state.dietPlanEntity,
            status: state.status,
            currentWeekIndex: state.currentWeekIndex,
            mealPlans: state.mealPlans,
            error: e,
            errorMessage: e.toString(),
          ),
        );
      }
    }
  }

  int getWeekNumberWithinPlan(
    DateTime startDate,
    DateTime endDate,
    DateTime currentDate,
  ) {
    if (currentDate.isBefore(startDate) || currentDate.isAfter(endDate)) {
      return 0; // or return 0, or throw an error, depending on your app logic
    }

    final daysDifference = currentDate.difference(startDate).inDays;
    return (daysDifference ~/ 7);
  }

  DietPlanStatus convertfromSeverStatus(String status) {
    if (status.toLowerCase() == 'in-progress') {
      return DietPlanStatus.started;
    }
    if (status.toLowerCase() == 'completed') {
      return DietPlanStatus.completed;
    }
    if (status.toLowerCase() == "not-started") {
      return DietPlanStatus.notStarted;
    }
    return DietPlanStatus.started;
  }

  static List<WeeklyBreakDown> convertWeeklyMealBreakdown(
    List<DailyMealBreakdownEntity> meals,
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

  List<WeeklyBreakDown> _updateMealStatus(
    List<WeeklyBreakDown> mealPlans,
    String mealId,
    MealPlanStatus newStatus,
  ) {
    return mealPlans.map((week) {
      final updatedDays = week.mealPlans.map((day) {
        final updatedMeals = day.meals.map((meal) {
          if (meal.id == mealId) {
            return meal.copyWith(status: newStatus);
          }
          return meal;
        }).toList();
        return day.copyWith(meals: updatedMeals);
      }).toList();
      return week.copyWith(mealPlans: updatedDays);
    }).toList();
  }

  Future<void> markMealPlanAsEaten({required MealEntity mealPlan}) async {
    if (state is DietPlanBlocWithMealPlanState) {
      final loadedState = state as DietPlanBlocWithMealPlanState;
      try {
        // Set loading
        final loadingMeals = _updateMealStatus(
          loadedState.mealPlans,
          mealPlan.id,
          MealPlanStatus.loading,
        );
        emit(loadedState.copyWith(mealPlans: loadingMeals));

        await dietRepository.markMealPlanAsEaten(
          mealPlanId: mealPlan.id,
          dietPlanId: state.dietPlanEntity.id,
        );

        // Set eaten
        final eatenMeals = _updateMealStatus(
          loadingMeals,
          mealPlan.id,
          MealPlanStatus.eaten,
        );
        emit(loadedState.copyWith(mealPlans: eatenMeals));
      } catch (e, stackTrace) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
        // Revert to initial
        final revertedMeals = _updateMealStatus(
          (state as DietPlanBlocWithMealPlanState).mealPlans,
          mealPlan.id,
          MealPlanStatus.initial,
        );
        emit(
          (state as DietPlanBlocWithMealPlanState).copyWith(
            mealPlans: revertedMeals,
          ),
        );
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

  Future<void> stopPlan({
    required BuildContext context,
    bool shouldShowDialog = false,
  }) async {
    if (state is DietPlanBlocLoadingState) return;
    final previousState = state;
    try {
      final shouldStop = await showDialog<(bool, double?)>(
        context: context,
        builder: (context) {
          return StopPlanDialog(plan: 'diet');
        },
      );

      if (shouldStop == null) return;
      if (shouldStop.$1 == false) return;

      emit(
        DietPlanBlocLoadingState(
          currentWeekIndex: state.currentWeekIndex,
          mealPlans: state.mealPlans,
          numberOfDaysCompleted: state.numberOfDaysCompleted,
          dietPlanEntity: state.dietPlanEntity,
          status: state.status,
        ),
      );

      await Future.wait([
        dietRepository.resetADietPlan(dietPlanId: state.dietPlanEntity.id),
        if (shouldStop.$2 != null)
          dietRepository.rateDietPlan(
            dietPlanId: state.dietPlanEntity.id,
            rating: shouldStop.$2!,
          ),
      ]);

      emit(
        DietPlanBlocWithMealPlanState(
          status: DietPlanStatus.notStarted,
          dietPlanEntity: state.dietPlanEntity,
          numberOfDaysCompleted: state.numberOfDaysCompleted,
          currentWeekIndex: 0,
          mealPlans: convertWeeklyMealBreakdown(
            state.dietPlanEntity.organizedMealPlans,
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(previousState);
    }
  }

  Future<void> startPlan() async {
    if (state is DietPlanBlocLoadingState) return;
    final previousState = state;
    try {
      emit(
        DietPlanBlocStartingPlanState(
          currentWeekIndex: state.currentWeekIndex,
          mealPlans: state.mealPlans,
          dietPlanEntity: state.dietPlanEntity,
          status: state.status,
          numberOfDaysCompleted: state.numberOfDaysCompleted,
        ),
      );
      final mealPlans = await dietRepository.startADietPlan(
        dietPlanId: state.dietPlanEntity.id,
      );

      final meals = mealPlans.mealPlans;

      await scheduleNotificationReminderForDietPlan(
        meals,
        state.dietPlanEntity.planTitle,
      );

      emit(
        DietPlanBlocWithMealPlanState(
          dietPlanEntity: state.dietPlanEntity,
          numberOfDaysCompleted: mealPlans.daysCompleted,
          mealPlans: convertWeeklyMealBreakdown(meals),
          status: convertfromSeverStatus(mealPlans.status),
          currentWeekIndex: getWeekNumberWithinPlan(
            mealPlans.startTime,
            mealPlans.endTime,
            DateTime.now(),
          ),
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(previousState);
    }
  }

  Future scheduleNotificationReminderForDietPlan(
    List<DailyMealBreakdownEntity> dailyPlans,
    String dietPlanName,
  ) async {
    try {
      for (var dayMeal in dailyPlans) {
        final day = dayMeal.date;
        if (day == null) continue;
        for (var meal in dayMeal.meals) {
          final recommendedTime = day.copyWith(
            hour: meal.recommendedTime.hour,
            minute: meal.recommendedTime.minute,
          );

          final missedTime = day.copyWith(
            hour: meal.missedBy.hour,
            minute: meal.missedBy.minute,
          );

          await Future.wait([
            NotificationService.scheduleNotification(
              id: recommendedTime.hour,
              date: recommendedTime,
              title: "$dietPlanName Diet Plan",
              body:
                  "It's time to eat ${meal.title} and mark your meal as eaten on the diet plan",
              androidNotificationChannelId:
                  Constants.dietPlanAndroidNotificationChannelId,
              androidNotificationChannelDescription:
                  Constants.dietPlanAndroidNotificationChannelDescription,
              isDaily: false,
            ),

            NotificationService.scheduleNotification(
              id: missedTime.hour,
              date: missedTime.subtract(Duration(minutes: 10)),
              title: "$dietPlanName Diet Plan",
              body:
                  "You have 10 minutes to eat ${meal.title} and mark your meal as eaten on the diet plan",
              androidNotificationChannelId:
                  Constants.dietPlanAndroidNotificationChannelId,
              androidNotificationChannelDescription:
                  Constants.dietPlanAndroidNotificationChannelDescription,
              isDaily: false,
            ),
          ]);
        }
      }
    } catch (e, stackTrace) {
      debugPrint("DEBUG: $e");
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
    }
  }
}
