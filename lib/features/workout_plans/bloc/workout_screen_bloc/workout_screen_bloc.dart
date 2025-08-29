import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc_state.dart';
import 'package:muta_app/features/workout_plans/data/repository/i_workout_plan_repository.dart'
    show IWorkoutPlanRepository;

import '../../entities/workout_plan_entity.dart';

class WorkoutScreenBloc extends Cubit<WorkoutScreenBlocState> {
  final IWorkoutPlanRepository workoutPlanRepository;

  WorkoutScreenBloc({required this.workoutPlanRepository})
    : super(WorkoutScreenStateInitialState());

  int page = 1;

  WorkoutScreenBlocState stateBeforeSearch = WorkoutScreenStateInitialState();

  Future<void> loadWorkoutScreen() async {
    if (state is WorkoutScreenStateLoadingState) return;

    try {
      if (state is! WorkoutScreenStateLoadedState) {
        emit(WorkoutScreenStateLoadingState());
      }

      final categories = await workoutPlanRepository.getWorkoutCategories();

      final [recommendedWorkoutPlans, onGoingWorkoutPlans] = await Future.wait([
        workoutPlanRepository.getAllWorkoutPlans(limit: 6, page: 1),
        workoutPlanRepository.getAllWorkoutPlans(limit: 6, page: 1),
        // workoutPlanRepository.getActiveWorkoutPlans(limit: 6, page: 1),
      ]);

      page++;

      emit(
        WorkoutScreenStateLoadedState(
          selectedCategoryIndex: 0,
          onGoingWorkoutPlans: onGoingWorkoutPlans,
          categories: categories,
          workoutPlans: recommendedWorkoutPlans,
          hasMore: recommendedWorkoutPlans.isNotEmpty,
          state: StateStatus.success,
        ),
      );
    } catch (e) {
      emit(WorkoutScreenStateErrorState(error: e, errorMessage: e.toString()));
    }
  }

  Future<void> selectWorkoutCategory({required int index}) async {
    if (state is WorkoutScreenStateLoadedState) {
      final loadedState = (state as WorkoutScreenStateLoadedState);
      final prevPage = page;
      try {
        emit(
          WorkoutScreenStateLoadedState(
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            categories: loadedState.categories,
            workoutPlans: loadedState.workoutPlans,
            hasMore: loadedState.hasMore,
            selectedCategoryIndex: index,
            state: StateStatus.loading,
          ),
        );
        page = 1;
        final List<WorkoutPlanEntity> workoutPlans =
            await _getWorkoutPlanBasedOnSelectedCategoryIndex(index);
        page++;

        emit(
          WorkoutScreenStateLoadedState(
            categories: loadedState.categories,
            workoutPlans: workoutPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: workoutPlans.isNotEmpty,
            state: StateStatus.success,
            selectedCategoryIndex: index,
          ),
        );
      } catch (e) {
        showErrorMessage(e.toString());
        page = prevPage;
        emit(loadedState);
      }
    }
  }

  void sortByNumberOfUser(SortOrder order) {
    if (state is WorkoutScreenStateLoadedState) {
      final loadedState = (state as WorkoutScreenStateLoadedState);
      if (loadedState.workoutPlans.isEmpty) return;

      loadedState.workoutPlans.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.users.compareTo(b.users),
          SortOrder.des => b.users.compareTo(a.users),
        };
      });

      emit(loadedState);
    }
  }

  void sortByRating(SortOrder order) {
    if (state is WorkoutScreenStateLoadedState) {
      final loadedState = (state as WorkoutScreenStateLoadedState);
      if (loadedState.workoutPlans.isEmpty) return;

      loadedState.workoutPlans.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.rating.compareTo(b.rating),
          SortOrder.des => b.rating.compareTo(a.rating),
        };
      });

      emit(loadedState);
    }
  }

  Future<void> loadMore() async {
    if (state is WorkoutScreenStateLoadedState) {
      final selectedCategoryIndex =
          (state as WorkoutScreenStateLoadedState).selectedCategoryIndex;
      final stateStatus = (state as WorkoutScreenStateLoadedState).state;
      final loadedState = (state as WorkoutScreenStateLoadedState);

      if (stateStatus == StateStatus.loading) return;

      try {
        emit(
          WorkoutScreenStateLoadedState(
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            workoutPlans: loadedState.workoutPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: loadedState.hasMore,
            state: StateStatus.loading,
          ),
        );

        List<WorkoutPlanEntity> workoutPlans =
            await _getWorkoutPlanBasedOnSelectedCategoryIndex(
              selectedCategoryIndex,
            );

        List<WorkoutPlanEntity> allWorkoutPlans = [
          ...loadedState.workoutPlans,
          ...workoutPlans,
        ];

        page++;

        emit(
          WorkoutScreenStateLoadedState(
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            workoutPlans: allWorkoutPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: workoutPlans.isNotEmpty,
            state: StateStatus.success,
          ),
        );
      } catch (e) {
        showErrorMessage(e.toString());
        emit(
          WorkoutScreenStateLoadedState(
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            workoutPlans: loadedState.workoutPlans,
            hasMore: loadedState.hasMore,
            state: StateStatus.error,
          ),
        );
      }
    }
  }

  Future<List<WorkoutPlanEntity>> _getWorkoutPlanBasedOnSelectedCategoryIndex(
    int index,
  ) async {
    late List<WorkoutPlanEntity> workoutPlans;

    switch (index) {
      case 0:
        workoutPlans = await workoutPlanRepository.getAllWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 1:
        workoutPlans = await workoutPlanRepository.getRecommendedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 2:
        workoutPlans = await workoutPlanRepository.getPopularWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 3:
        workoutPlans = await workoutPlanRepository.getActiveWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 4:
        workoutPlans = await workoutPlanRepository.getCompletedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      default:
        workoutPlans = await workoutPlanRepository.getAllWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
    }
    return workoutPlans;
  }

  void clearSearchResult() {
    emit(stateBeforeSearch);
  }

  Future<void> searchForAWorkoutPlanByName({required String name}) async {
    if (name.trim().isEmpty) return;
    if (state is! WorkoutScreenSearchState) {
      stateBeforeSearch = state;
    }
    if (state is WorkoutScreenSearchState &&
        (state as WorkoutScreenSearchState).state == StateStatus.loading) {
      return;
    }

    try {
      emit(
        WorkoutScreenSearchState(
          searchQuery: name,
          searchResults: [],
          state: StateStatus.loading,
        ),
      );

      final searchResults = await workoutPlanRepository.searchWorkoutPlanByName(
        name: name,
        limit: 6,
        page: 1,
      );

      emit(
        WorkoutScreenSearchState(
          searchQuery: name,
          searchResults: searchResults,
          state:
              searchResults.isEmpty ? StateStatus.empty : StateStatus.success,
        ),
      );
    } catch (e) {
      emit(
        WorkoutScreenSearchState(
          searchQuery: name,
          searchResults: [],
          state: StateStatus.error,
          errorMessage: e.toString(),
          error: e,
        ),
      );
    }
  }
}
