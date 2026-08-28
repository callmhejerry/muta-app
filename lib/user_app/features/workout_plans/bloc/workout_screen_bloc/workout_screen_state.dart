// Two screen modes:
import 'package:equatable/equatable.dart';
import 'package:muta_app/core/utils/feed_key.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_category_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

abstract class ViewMode extends Equatable {
  const ViewMode();
}

class BrowseMode extends ViewMode {
  final FeedKey currentKey;
  final Map<FeedKey, PagingCache<WorkoutPlanEntity>> feeds; // cache by key
  const BrowseMode({required this.currentKey, required this.feeds});
  @override
  List<Object?> get props => [currentKey, feeds];

  BrowseMode copyWith({
    FeedKey? currentKey,
    Map<FeedKey, PagingCache<WorkoutPlanEntity>>? feeds,
  }) => BrowseMode(
    currentKey: currentKey ?? this.currentKey,
    feeds: feeds ?? this.feeds,
  );
}

class SearchMode extends ViewMode {
  final String query;
  final PagingCache<WorkoutPlanEntity> results;
  const SearchMode({required this.query, required this.results});
  @override
  List<Object?> get props => [query, results];

  SearchMode copyWith({
    String? query,
    PagingCache<WorkoutPlanEntity>? results,
  }) =>
      SearchMode(query: query ?? this.query, results: results ?? this.results);
}

class WorkoutScreenBlocState {
  final Loadable<List<ActiveWorkoutPlanEntity>> ongoing; // section 2
  final Loadable<List<WorkoutCategoryEntity>> categories; // section 3
  final ViewMode mode; // section 4 list depends on this
  final BrowseMode lastBrowse; // stash to restore after search
  const WorkoutScreenBlocState({
    required this.ongoing,
    required this.categories,
    required this.mode,
    required this.lastBrowse,
  });
  WorkoutScreenBlocState copyWith({
    Loadable<List<ActiveWorkoutPlanEntity>>? ongoing,
    Loadable<List<WorkoutCategoryEntity>>? categories,
    ViewMode? mode,
    BrowseMode? lastBrowse,
  }) => WorkoutScreenBlocState(
    ongoing: ongoing ?? this.ongoing,
    categories: categories ?? this.categories,
    mode: mode ?? this.mode,
    lastBrowse: lastBrowse ?? this.lastBrowse,
  );
  // @override
  // List<Object?> get props => [ongoing, categories, mode, lastBrowse];
}
