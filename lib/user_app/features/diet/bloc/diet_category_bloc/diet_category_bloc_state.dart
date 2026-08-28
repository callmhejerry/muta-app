import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class DietCategoryBlocState {
  final StateStatus status;
  final List<DietPlanEntity> dietPlans;
  final String? errorMessage;
  final dynamic error;
  final bool hasMore;
  final bool inSearchState;
  final List<DietPlanEntity> searchResults;
  final StateStatus searchStatus;
  final String? searchErrorMessage;

  DietCategoryBlocState({
    required this.dietPlans,
    required this.error,
    required this.errorMessage,
    required this.status,
    required this.hasMore,
    required this.searchResults,
    required this.inSearchState,
    required this.searchErrorMessage,
    required this.searchStatus,
  });

  DietCategoryBlocState copyWith({
    StateStatus? status,
    List<DietPlanEntity>? dietPlans,
    String? errorMessage,
    bool? hasMore,
    dynamic error,
    bool? inSearchState,
    bool? isSearching,
    List<DietPlanEntity>? searchResults,
    String? searchErrorMessage,
    StateStatus? searchStatus,
  }) {
    return DietCategoryBlocState(
      searchErrorMessage: searchErrorMessage ?? this.searchErrorMessage,
      searchStatus: searchStatus ?? this.searchStatus,
      hasMore: hasMore ?? this.hasMore,
      dietPlans: dietPlans ?? this.dietPlans,
      error: error,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      inSearchState: inSearchState ?? this.inSearchState,
      searchResults: searchResults ?? this.searchResults,
    );
  }
}
