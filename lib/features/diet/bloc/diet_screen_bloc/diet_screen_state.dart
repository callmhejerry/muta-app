import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/diet/entities/diet_category_entity.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';

sealed class DietScreenBlocState {}

class DietScreenStateInitialState extends DietScreenBlocState {}

class DietScreenStateLoadingState extends DietScreenBlocState {}

class DietScreenStateErrorState extends DietScreenBlocState {
  final dynamic error;
  final String errorMessage;

  DietScreenStateErrorState({required this.error, required this.errorMessage});
}

class DietScreenStateLoadedState extends DietScreenBlocState {
  final List<DietCategoryEntity> categories;
  final int selectedCategoryIndex;
  final List<DietPlanEntity> dietPlans;
  final List<DietPlanEntity> onGoingDietPlans;
  final bool hasMore;
  final StateStatus state;

  final List<String> dietCategory = [
    'All Diet Plans',
    'Recommended For You',
    'Popular Diet Plans',
    'Active Diet Plans',
    'Completed Diet Plans',
  ];

  DietScreenStateLoadedState({
    required this.categories,
    required this.onGoingDietPlans,
    required this.selectedCategoryIndex,
    required this.dietPlans,
    required this.hasMore,
    required this.state,
  });
}

class DietScreenSearchState extends DietScreenBlocState {
  final String searchQuery;
  final List<DietPlanEntity> searchResults;
  final StateStatus state;
  final String? errorMessage;
  final dynamic error;

  DietScreenSearchState({
    required this.searchQuery,
    required this.searchResults,
    required this.state,
    this.errorMessage,
    this.error,
  });

  DietScreenSearchState copyWith({
    String? searchQuery,
    List<DietPlanEntity>? searchResults,
    StateStatus? state,
    String? errorMessage,
    dynamic error,
  }) {
    return DietScreenSearchState(
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: searchResults ?? this.searchResults,
      state: state ?? this.state,
      errorMessage: errorMessage ?? this.errorMessage,
      error: error ?? this.error,
    );
  }
}
