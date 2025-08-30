import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_state.dart';
import 'package:muta_app/features/diet/data/repository/i_diet_repository.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

class DietScreenBloc extends Cubit<DietScreenBlocState> {
  final IDietRepository dietRepository;

  DietScreenBloc({required this.dietRepository})
    : super(DietScreenStateInitialState());

  int page = 1;

  DietScreenBlocState stateBeforeSearch = DietScreenStateInitialState();

  Future<void> loadDietScreen() async {
    if (state is DietScreenStateLoadingState) return;

    try {
      if (state is! DietScreenStateLoadedState) {
        emit(DietScreenStateLoadingState());
      }

      final categories = await dietRepository.getDietCategories();

      final [recommendedDietPlans, onGoingDietPlans] = await Future.wait([
        dietRepository.getAllDietPlans(limit: 6, page: 1),
        dietRepository.getActiveDietPlans(),
      ]);

      page++;

      emit(
        DietScreenStateLoadedState(
          selectedCategoryIndex: 0,
          onGoingDietPlans: onGoingDietPlans,
          categories: categories,
          dietPlans: recommendedDietPlans,
          hasMore: recommendedDietPlans.isNotEmpty,
          state: StateStatus.success,
        ),
      );
    } catch (e) {
      emit(DietScreenStateErrorState(error: e, errorMessage: e.toString()));
    }
  }

  Future<void> selectDietCategory({required int index}) async {
    if (state is DietScreenStateLoadedState) {
      final loadedState = (state as DietScreenStateLoadedState);
      final prevPage = page;
      try {
        emit(
          DietScreenStateLoadedState(
            onGoingDietPlans: loadedState.onGoingDietPlans,
            categories: loadedState.categories,
            dietPlans: loadedState.dietPlans,
            hasMore: loadedState.hasMore,
            selectedCategoryIndex: index,
            state: StateStatus.loading,
          ),
        );
        page = 1;
        final List<DietPlanEntity> dietPlans =
            await _getDietPlanBasedOnSelectedCategoryIndex(index);
        page++;

        emit(
          DietScreenStateLoadedState(
            categories: loadedState.categories,
            dietPlans: dietPlans,
            onGoingDietPlans: loadedState.onGoingDietPlans,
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
    if (state is DietScreenStateLoadedState) {
      final loadedState = (state as DietScreenStateLoadedState);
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
    if (state is DietScreenStateLoadedState) {
      final loadedState = (state as DietScreenStateLoadedState);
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
    if (state is DietScreenStateLoadedState) {
      final selectedCategoryIndex =
          (state as DietScreenStateLoadedState).selectedCategoryIndex;
      final stateStatus = (state as DietScreenStateLoadedState).state;
      final loadedState = (state as DietScreenStateLoadedState);

      if (stateStatus == StateStatus.loading) return;

      try {
        emit(
          DietScreenStateLoadedState(
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            dietPlans: loadedState.dietPlans,
            onGoingDietPlans: loadedState.onGoingDietPlans,
            hasMore: loadedState.hasMore,
            state: StateStatus.loading,
          ),
        );

        List<DietPlanEntity> dietPlans =
            await _getDietPlanBasedOnSelectedCategoryIndex(
              selectedCategoryIndex,
            );

        List<DietPlanEntity> allDietPlans = [
          ...loadedState.dietPlans,
          ...dietPlans,
        ];

        page++;

        emit(
          DietScreenStateLoadedState(
            selectedCategoryIndex: selectedCategoryIndex,
            categories: loadedState.categories,
            dietPlans: allDietPlans,
            onGoingDietPlans: loadedState.onGoingDietPlans,
            hasMore: dietPlans.isNotEmpty,
            state: StateStatus.success,
          ),
        );
      } catch (e) {
        showErrorMessage(e.toString());
        emit(
          DietScreenStateLoadedState(
            onGoingDietPlans: loadedState.onGoingDietPlans,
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

  Future<List<DietPlanEntity>> _getDietPlanBasedOnSelectedCategoryIndex(
    int index,
  ) async {
    late List<DietPlanEntity> dietPlans;

    switch (index) {
      case 0:
        dietPlans = await dietRepository.getAllDietPlans(page: page, limit: 6);
        break;
      case 1:
        dietPlans = await dietRepository.getRecommendedDietPlans(
          page: page,
          limit: 6,
        );
        break;
      case 2:
        dietPlans = await dietRepository.getPopularDietPlans(
          page: page,
          limit: 6,
        );
        break;
      case 3:
        dietPlans = await dietRepository.getActiveDietPlans(
          page: page,
          limit: 6,
        );
        break;
      case 4:
        dietPlans = await dietRepository.getCompletedDietPlans(
          page: page,
          limit: 6,
        );
        break;
      default:
        dietPlans = await dietRepository.getAllDietPlans(page: page, limit: 6);
        break;
    }
    return dietPlans;
  }

  void clearSearchResult() {
    emit(stateBeforeSearch);
  }

  Future<void> searchForADietPlanByName({required String name}) async {
    if (name.trim().isEmpty) return;
    if (state is! DietScreenSearchState) {
      stateBeforeSearch = state;
    }
    if (state is DietScreenSearchState &&
        (state as DietScreenSearchState).state == StateStatus.loading) {
      return;
    }

    try {
      emit(
        DietScreenSearchState(
          searchQuery: name,
          searchResults: [],
          state: StateStatus.loading,
        ),
      );

      final searchResults = await dietRepository.searchDietPlanByName(
        name: name,
        limit: 6,
        page: 1,
      );

      emit(
        DietScreenSearchState(
          searchQuery: name,
          searchResults: searchResults,
          state:
              searchResults.isEmpty ? StateStatus.empty : StateStatus.success,
        ),
      );
    } catch (e) {
      showErrorMessage(e.toString());
      emit(
        DietScreenSearchState(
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
