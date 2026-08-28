import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_category_bloc/workout_category_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

class WorkoutCategoryBloc extends Cubit<WorkoutCategoryBlocState> {
  final IWorkoutPlanRepository workoutRepository;

  WorkoutCategoryBloc({required this.workoutRepository})
    : super(
        WorkoutCategoryBlocState(
          workoutPlans: [],
          searchErrorMessage: null,
          searchStatus: StateStatus.initial,
          hasMore: true,
          error: null,
          errorMessage: null,
          status: StateStatus.initial,
          inSearchState: false,
          searchResults: [],
        ),
      );

  int page = 1;

  void sortWorkoutByRating(SortOrder order) {
    if (state.status == StateStatus.success) {
      final workouts = List<WorkoutPlanEntity>.from(state.workoutPlans);
      workouts.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.rating.compareTo(b.rating),
          SortOrder.des => b.rating.compareTo(a.rating),
        };
      });
      emit(state.copyWith(workoutPlans: workouts));
    }
  }

  Future<void> searchForWorkout({required String workoutName}) async {
    if (workoutName.trim().isEmpty) return;

    if (state.inSearchState && state.searchStatus == StateStatus.loading) {
      return;
    }

    try {
      emit(
        state.copyWith(searchStatus: StateStatus.loading, inSearchState: true),
      );

      final searchResults = await workoutRepository.searchWorkoutPlanByName(
        name: workoutName,
        limit: 6,
        page: 1,
      );

      emit(
        state.copyWith(
          searchResults: searchResults,
          searchStatus: StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      emit(
        state.copyWith(
          searchStatus: StateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void clearSearch() {
    if (state.inSearchState) {
      emit(
        state.copyWith(
          inSearchState: false,
          searchErrorMessage: null,
          searchStatus: StateStatus.initial,
          searchResults: [],
        ),
      );
    }
  }

  void sortWorkoutByUsers(SortOrder order) {
    if (state.status == StateStatus.success) {
      final workouts = List<WorkoutPlanEntity>.from(state.workoutPlans);
      workouts.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.users.compareTo(b.users),
          SortOrder.des => b.users.compareTo(a.users),
        };
      });

      emit(state.copyWith(workoutPlans: workouts));
    }
  }

  Future<void> getWorkoutsByCategory({
    required String category,
    required String categoryId,
  }) async {
    if (state.status == StateStatus.loading ||
        state.status == StateStatus.success) {
      return;
    }
    try {
      emit(state.copyWith(status: StateStatus.loading));
      page = 1;
      final workoutPlans = await workoutRepository.getWorkoutPlansByCategory(
        categoryId: categoryId,
        limit: 6,
        page: page,
      );
      page++;
      emit(
        state.copyWith(
          workoutPlans: workoutPlans,
          status: StateStatus.success,
          hasMore: workoutPlans.length >= 6,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          status: StateStatus.error,
        ),
      );
    }
  }

  Future<void> getMoreWorkoutByCategory({
    required String category,
    required String categoryId,
  }) async {
    if (state.status == StateStatus.loading) {
      return;
    }
    try {
      emit(state.copyWith(status: StateStatus.loading));

      final workoutPlans = await workoutRepository.getWorkoutPlansByCategory(
        categoryId: categoryId,
        limit: 6,
        page: page,
      );

      page++;

      final allWorkoutPlans = [...state.workoutPlans, ...workoutPlans];

      emit(
        state.copyWith(
          workoutPlans: allWorkoutPlans,
          status: StateStatus.success,
          hasMore: workoutPlans.isNotEmpty,
        ),
      );
    } catch (e) {
      emit(state.copyWith(error: e, errorMessage: e.toString()));
    }
  }
}
