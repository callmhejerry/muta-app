import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';

class WorkoutCategoryBlocState {
  final StateStatus status;
  final List<WorkoutPlanEntity> workoutPlans;
  final String? errorMessage;
  final dynamic error;
  final bool hasMore;
  final bool inSearchState;
  final List<WorkoutPlanEntity> searchResults;
  final StateStatus searchStatus;
  final String? searchErrorMessage;

  WorkoutCategoryBlocState({
    required this.workoutPlans,
    required this.error,
    required this.errorMessage,
    required this.status,
    required this.hasMore,
    required this.searchResults,
    required this.inSearchState,
    required this.searchErrorMessage,
    required this.searchStatus,
  });

  WorkoutCategoryBlocState copyWith({
    StateStatus? status,
    List<WorkoutPlanEntity>? workoutPlans,
    String? errorMessage,
    bool? hasMore,
    dynamic error,
    bool? inSearchState,
    bool? isSearching,
    List<WorkoutPlanEntity>? searchResults,
    String? searchErrorMessage,
    StateStatus? searchStatus,
  }) {
    return WorkoutCategoryBlocState(
      searchErrorMessage: searchErrorMessage ?? this.searchErrorMessage,
      searchStatus: searchStatus ?? this.searchStatus,
      hasMore: hasMore ?? this.hasMore,
      workoutPlans: workoutPlans ?? this.workoutPlans,
      error: error,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      inSearchState: inSearchState ?? this.inSearchState,
      searchResults: searchResults ?? this.searchResults,
    );
  }
}
