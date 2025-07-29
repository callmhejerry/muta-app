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
        workoutPlanRepository.getActiveWorkoutPlans(limit: 6, page: 1),
      ]);

      page++;

      emit(
        WorkoutScreenStateLoadedState(
          selectedCategoryIndex: 0,
          onGoingWorkoutPlans: onGoingWorkoutPlans,
          categories: categories,
          dietPlans: recommendedWorkoutPlans,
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
            dietPlans: loadedState.dietPlans,
            hasMore: loadedState.hasMore,
            selectedCategoryIndex: index,
            state: StateStatus.loading,
          ),
        );
        page = 1;
        final List<WorkoutPlanEntity> dietPlans =
            await _getWorkoutPlanBasedOnSelectedCategoryIndex(index);
        page++;

        emit(
          WorkoutScreenStateLoadedState(
            categories: loadedState.categories,
            dietPlans: dietPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: dietPlans.isNotEmpty,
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
      if (loadedState.dietPlans.isEmpty) return;

      loadedState.dietPlans.sort((a, b) {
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
      if (loadedState.dietPlans.isEmpty) return;

      loadedState.dietPlans.sort((a, b) {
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
            dietPlans: loadedState.dietPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: loadedState.hasMore,
            state: StateStatus.loading,
          ),
        );

        List<WorkoutPlanEntity> dietPlans =
            await _getWorkoutPlanBasedOnSelectedCategoryIndex(
              selectedCategoryIndex,
            );

        List<WorkoutPlanEntity> allWorkoutPlans = [
          ...loadedState.dietPlans,
          ...dietPlans,
        ];

        page++;

        emit(
          WorkoutScreenStateLoadedState(
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            dietPlans: allWorkoutPlans,
            onGoingWorkoutPlans: loadedState.onGoingWorkoutPlans,
            hasMore: dietPlans.isNotEmpty,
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
            dietPlans: loadedState.dietPlans,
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
    late List<WorkoutPlanEntity> dietPlans;

    switch (index) {
      case 0:
        dietPlans = await workoutPlanRepository.getAllWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 1:
        dietPlans = await workoutPlanRepository.getRecommendedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 2:
        dietPlans = await workoutPlanRepository.getPopularWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 3:
        dietPlans = await workoutPlanRepository.getActiveWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case 4:
        dietPlans = await workoutPlanRepository.getCompletedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      default:
        dietPlans = await workoutPlanRepository.getAllWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
    }
    return dietPlans;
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
