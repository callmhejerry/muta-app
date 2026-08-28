import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_category_bloc/diet_category_bloc_state.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class DietCategoryBloc extends Cubit<DietCategoryBlocState> {
  final IDietRepository dietRepository;

  DietCategoryBloc({required this.dietRepository})
    : super(
        DietCategoryBlocState(
          dietPlans: [],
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

  void sortDietByRating(SortOrder order) {
    if (state.status == StateStatus.success) {
      final diets = List<DietPlanEntity>.from(state.dietPlans);
      diets.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.rating.compareTo(b.rating),
          SortOrder.des => b.rating.compareTo(a.rating),
        };
      });
      emit(state.copyWith(dietPlans: diets));
    }
  }

  Future<void> searchForMeal({required String mealName}) async {
    if (mealName.trim().isEmpty) return;

    if (state.inSearchState && state.searchStatus == StateStatus.loading) {
      return;
    }

    try {
      emit(
        state.copyWith(searchStatus: StateStatus.loading, inSearchState: true),
      );

      final searchResults = await dietRepository.searchDietPlanByName(
        name: mealName,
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

  void sortDietByUsers(SortOrder order) {
    if (state.status == StateStatus.success) {
      final diets = List<DietPlanEntity>.from(state.dietPlans);
      diets.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.users.compareTo(b.users),
          SortOrder.des => b.users.compareTo(a.users),
        };
      });

      emit(state.copyWith(dietPlans: diets));
    }
  }

  Future<void> getDietsByCategory({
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
      final dietPlans = await dietRepository.getDietPlanByCategory(
        category: category,
        id: categoryId,
        limit: 6,
        page: page,
      );
      page++;
      emit(
        state.copyWith(
          dietPlans: dietPlans,
          status: dietPlans.isEmpty ? StateStatus.empty : StateStatus.success,
          hasMore: dietPlans.length >= 6,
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

  Future<void> getMoreDietByCategory({
    required String category,
    required String categoryId,
  }) async {
    if (state.status == StateStatus.loading) {
      return;
    }
    try {
      emit(state.copyWith(status: StateStatus.loading));

      final dietPlans = await dietRepository.getDietPlanByCategory(
        category: category,
        id: categoryId,
        limit: 6,
        page: page,
      );

      page++;

      final allDietPlans = [...state.dietPlans, ...dietPlans];

      emit(
        state.copyWith(
          dietPlans: allDietPlans,
          status: StateStatus.success,
          hasMore: dietPlans.length >= 6,
        ),
      );
    } catch (e) {
      emit(state.copyWith(error: e, errorMessage: e.toString()));
    }
  }
}
