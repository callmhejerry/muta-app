import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/workout_plans/entities/workout_category_entity.dart'
    show WorkoutCategoryEntity;

import '../../entities/workout_plan_entity.dart';

sealed class WorkoutScreenBlocState {}

class WorkoutScreenStateInitialState extends WorkoutScreenBlocState {}

class WorkoutScreenStateLoadingState extends WorkoutScreenBlocState {}

class WorkoutScreenStateErrorState extends WorkoutScreenBlocState {
  final dynamic error;
  final String errorMessage;

  WorkoutScreenStateErrorState({
    required this.error,
    required this.errorMessage,
  });
}

class WorkoutScreenStateLoadedState extends WorkoutScreenBlocState {
  final List<WorkoutCategoryEntity> categories;
  final int selectedCategoryIndex;
  final List<WorkoutPlanEntity> workoutPlans;
  final List<WorkoutPlanEntity> onGoingWorkoutPlans;
  final bool hasMore;
  final StateStatus state;

  final List<String> workoutCategory = [
    'All Workout Plans',
    'Recommended For You',
    'Popular Workout Plans',
    'Active Workout Plans',
    'Completed Workout Plans',
  ];

  WorkoutScreenStateLoadedState({
    required this.categories,
    required this.onGoingWorkoutPlans,
    required this.selectedCategoryIndex,
    required this.workoutPlans,
    required this.hasMore,
    required this.state,
  });
}

class WorkoutScreenSearchState extends WorkoutScreenBlocState {
  final String searchQuery;
  final List<WorkoutPlanEntity> searchResults;
  final StateStatus state;
  final String? errorMessage;
  final dynamic error;

  WorkoutScreenSearchState({
    required this.searchQuery,
    required this.searchResults,
    required this.state,
    this.errorMessage,
    this.error,
  });

  WorkoutScreenSearchState copyWith({
    String? searchQuery,
    List<WorkoutPlanEntity>? searchResults,
    StateStatus? state,
    String? errorMessage,
    dynamic error,
  }) {
    return WorkoutScreenSearchState(
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: searchResults ?? this.searchResults,
      state: state ?? this.state,
      errorMessage: errorMessage ?? this.errorMessage,
      error: error ?? this.error,
    );
  }
}
