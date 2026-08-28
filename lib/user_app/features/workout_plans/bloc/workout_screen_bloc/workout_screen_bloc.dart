import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/feed_key.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

enum WorkoutFeedKind implements IFeedKind {
  recommended,
  popular,
  active,
  completed,
  all;

  String get name {
    switch (this) {
      case WorkoutFeedKind.recommended:
        return 'Recommended For You';
      case WorkoutFeedKind.popular:
        return 'Popular Workout Plans';
      case WorkoutFeedKind.active:
        return 'Active Workout Plans';
      case WorkoutFeedKind.completed:
        return 'Completed Workout Plans';
      case WorkoutFeedKind.all:
        return 'All Workout Plans';
    }
  }
}

class WorkoutScreenBloc extends Cubit<WorkoutScreenBlocState> {
  final IWorkoutPlanRepository workoutPlanRepository;
  WorkoutScreenBloc({required this.workoutPlanRepository}) : super(_initial());

  static WorkoutScreenBlocState _initial() {
    final defaultKey = FeedKey(WorkoutFeedKind.all, SortOrder.asc);
    final browse = BrowseMode(
      currentKey: defaultKey,
      feeds: {defaultKey: const PagingCache(status: StateStatus.loading)},
    );
    return WorkoutScreenBlocState(
      ongoing: const Loadable(status: StateStatus.initial),
      categories: const Loadable(status: StateStatus.initial),
      mode: browse,
      lastBrowse: browse,
    );
  }

  Future<void> loadCategories() async {
    if (state.categories.status == StateStatus.loading) return;

    if (state.categories.data == null) {
      emit(
        state.copyWith(
          categories: state.categories.copy(status: StateStatus.loading),
        ),
      );
    }

    try {
      final items = await workoutPlanRepository.getWorkoutPlanCategories();
      emit(
        state.copyWith(
          categories: Loadable(status: StateStatus.success, data: items),
        ),
      );
    } catch (err) {
      emit(
        state.copyWith(
          categories: Loadable(
            status: StateStatus.error,
            error: err,
            errorMessage: err.toString(),
          ),
        ),
      );
    }
  }

  Future<void> loadOngoingPlans() async {
    if (state.ongoing.status == StateStatus.loading) return;
    if (state.ongoing.data == null) {
      emit(
        state.copyWith(
          ongoing: state.ongoing.copy(status: StateStatus.loading),
        ),
      );
    }
    try {
      final items = await workoutPlanRepository.getActiveWorkoutPlans(
        limit: 6,
        page: 1,
      );
      emit(
        state.copyWith(
          ongoing: Loadable(status: StateStatus.success, data: items),
        ),
      );
    } catch (err) {
      emit(
        state.copyWith(
          ongoing: Loadable(
            status: StateStatus.error,
            error: err,
            errorMessage: err.toString(),
          ),
        ),
      );
    }
  }

  Future<void> loadWorkoutPlans({WorkoutFeedKind? workoutFeedKind}) async {
    var browse = _asBrowse(state.mode);
    if (browse != null) {
      final key = workoutFeedKind != null
          ? FeedKey(workoutFeedKind, SortOrder.asc)
          : browse.currentKey;
      browse = workoutFeedKind != null
          ? BrowseMode(
              currentKey: key,
              feeds: {key: PagingCache(status: StateStatus.initial)},
            )
          : browse;
      try {
        final page1 = await _getWorkoutPlanBasedOnFeedKind(key.kind, 1);

        final updated = browse.feeds.map((k, v) => MapEntry(k, v));

        updated[key] = browse.feeds[key]!.copyWith(
          items: page1,
          hasMore: page1.length >= 6,
          nextPage: page1.length >= 6 ? 2 : 1,
          status: StateStatus.success,
          error: null,
        );

        final newBrowse = browse.copyWith(feeds: updated);
        emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));
      } catch (err) {
        final updated = browse.feeds.map((k, v) => MapEntry(k, v));
        updated[key] = browse.feeds[key]!.copyWith(
          status: StateStatus.error,
          error: err,
          errorMessage: err.toString(),
        );

        final newBrowse = browse.copyWith(feeds: updated);
        emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));
      }
    }
  }

  Future<void> loadWorkoutScreen({
    bool shouldLoadOngoingPlans = true,
    WorkoutFeedKind? workoutFeedKind,
  }) async {
    unawaited(loadCategories());
    if (shouldLoadOngoingPlans) unawaited(loadOngoingPlans());

    await loadWorkoutPlans(workoutFeedKind: workoutFeedKind);
  }

  Future<void> selectWorkoutCategory(IFeedKind feedKind) async {
    final browse = _ensureBrowse();
    final key = FeedKey(feedKind, browse.currentKey.sort);
    var feeds = Map<FeedKey, PagingCache<WorkoutPlanEntity>>.from(browse.feeds);

    if (!feeds.containsKey(key)) {
      feeds[key] = const PagingCache(status: StateStatus.loading);
    }

    final newBrowse = BrowseMode(currentKey: key, feeds: feeds);
    emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));

    try {
      final page1 = await _getWorkoutPlanBasedOnFeedKind(key.kind, 1);
      feeds = Map.from(feeds);
      feeds[key] = feeds[key]!.copyWith(
        items: page1,
        hasMore: page1.length >= 6,
        nextPage: page1.length >= 6 ? 2 : 1,
        status: StateStatus.success,
        error: null,
      );
      final after = BrowseMode(currentKey: key, feeds: feeds);
      emit(state.copyWith(mode: after, lastBrowse: after));
    } catch (err) {
      feeds = Map.from(feeds);
      feeds[key] = feeds[key]!.copyWith(status: StateStatus.error, error: err);
      final after = BrowseMode(currentKey: key, feeds: feeds);
      emit(state.copyWith(mode: after, lastBrowse: after));
    }
  }

  void sortByNumberOfUser(SortOrder order) {
    final browse = _ensureBrowse();
    final key = FeedKey(browse.currentKey.kind, order);
    final currentKey = browse.currentKey;

    var feeds = Map<FeedKey, PagingCache<WorkoutPlanEntity>>.from(browse.feeds);

    if (feeds.containsKey(currentKey)) {
      feeds[currentKey]!.items.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.users.compareTo(b.users),
          SortOrder.des => b.users.compareTo(a.users),
        };
      });

      final newBrowse = BrowseMode(currentKey: key, feeds: feeds);

      emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));
      return;
    }
  }

  void sortByRating(SortOrder order) {
    final browse = _ensureBrowse();
    final key = FeedKey(browse.currentKey.kind, order);
    final currentKey = browse.currentKey;

    var feeds = Map<FeedKey, PagingCache<WorkoutPlanEntity>>.from(browse.feeds);

    if (feeds.containsKey(currentKey)) {
      feeds[currentKey]!.items.sort((a, b) {
        return switch (order) {
          SortOrder.asc => a.rating.compareTo(b.rating),
          SortOrder.des => b.rating.compareTo(a.rating),
        };
      });

      final newBrowse = BrowseMode(currentKey: key, feeds: feeds);

      emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));
      return;
    }
  }

  Future<void> loadMore() async {
    var mode = state.mode;

    if (mode is BrowseMode) {
      final key = mode.currentKey;
      final cache = mode.feeds[key] ?? const PagingCache<WorkoutPlanEntity>();
      if (!cache.hasMore ||
          cache.isLoadingMore ||
          cache.status == StateStatus.loading) {
        return;
      }

      final feeds = Map<FeedKey, PagingCache<WorkoutPlanEntity>>.from(
        mode.feeds,
      );
      feeds[key] = cache.copyWith(isLoadingMore: true);
      final pre = mode.copyWith(feeds: feeds);
      emit(state.copyWith(mode: pre, lastBrowse: pre));
      try {
        final page = await _getWorkoutPlanBasedOnFeedKind(
          key.kind,
          cache.nextPage,
        );

        final appended = [...cache.items, ...page];
        feeds[key] = cache.copyWith(
          items: appended,
          hasMore: page.length >= 6,
          nextPage: page.length >= 6 ? cache.nextPage + 1 : cache.nextPage,
          isLoadingMore: false,
        );
        final after = mode.copyWith(feeds: feeds);
        emit(state.copyWith(mode: after, lastBrowse: after));
      } catch (_) {
        // swallow load-more errors; set isLoadingMore false
        feeds[key] = cache.copyWith(isLoadingMore: false);
        final after = mode.copyWith(feeds: feeds);
        emit(state.copyWith(mode: after, lastBrowse: after));
      }
      return;
    }

    if (mode is SearchMode) {
      final cache = mode.results;
      if (!cache.hasMore ||
          cache.isLoadingMore ||
          cache.status == StateStatus.loading) {
        return;
      }

      final pre = mode.copyWith(results: cache.copyWith(isLoadingMore: true));
      emit(state.copyWith(mode: pre));
      try {
        final page = await workoutPlanRepository.searchWorkoutPlanByName(
          name: mode.query,
          page: cache.nextPage,
          limit: 6,
        );
        final appended = [...cache.items, ...page];
        final after = mode.copyWith(
          results: cache.copyWith(
            items: appended,
            hasMore: page.length >= 6,
            nextPage: page.length >= 6 ? cache.nextPage + 1 : cache.nextPage,
            isLoadingMore: false,
          ),
        );
        emit(state.copyWith(mode: after));
      } catch (_) {
        emit(
          state.copyWith(
            mode: mode.copyWith(results: cache.copyWith(isLoadingMore: false)),
          ),
        );
      }
    }
  }

  Future<void> searchForAWorkoutPlanByName({required String name}) async {
    if (name.trim().isEmpty) return;
    if (state.mode is! SearchMode) {
      final browse = _asBrowse(state.mode) ?? state.lastBrowse;
      emit(
        state.copyWith(
          mode: SearchMode(query: name, results: const PagingCache()),
          lastBrowse: browse,
        ),
      );
    }
    final mode = state.mode;
    if (mode is SearchMode && mode.results.status == StateStatus.loading) {
      return;
    }

    try {
      emit(
        state.copyWith(
          mode: SearchMode(
            query: name,
            results: const PagingCache(status: StateStatus.loading),
          ),
        ),
      );

      final searchResults = await workoutPlanRepository.searchWorkoutPlanByName(
        name: name,
        limit: 6,
        page: 1,
      );

      emit(
        state.copyWith(
          mode: SearchMode(
            query: name,
            results: PagingCache(
              items: searchResults,
              hasMore: searchResults.length >= 6,
              nextPage: searchResults.length >= 6 ? 2 : 1,
              status: StateStatus.success,
            ),
          ),
        ),
      );
    } catch (err) {
      emit(
        state.copyWith(
          mode: SearchMode(
            query: name,
            results: PagingCache(
              status: StateStatus.error,
              error: err,
              errorMessage: err.toString(),
            ),
          ),
        ),
      );
    }
  }

  void clearSearchResult() {
    emit(state.copyWith(mode: state.lastBrowse));
  }

  Future<void> onRetry(String which) async {
    switch (which) {
      case 'ongoing':
        loadOngoingPlans();
        break;
      case 'categories':
        loadCategories();
        break;
      case 'feed':
        _retryLoadWorkoutPlans();
        break;
      case 'search':
        final mode = state.mode;
        if (mode is SearchMode) {
          emit(
            state.copyWith(
              mode: mode.copyWith(
                results: const PagingCache(status: StateStatus.loading),
              ),
            ),
          );
          try {
            final page1 = await workoutPlanRepository.searchWorkoutPlanByName(
              name: mode.query,
              page: 1,
              limit: 6,
            );
            emit(
              state.copyWith(
                mode: mode.copyWith(
                  results: PagingCache(
                    items: page1,
                    hasMore: page1.length >= 6,
                    nextPage: page1.length >= 6 ? 2 : 1,
                    status: StateStatus.success,
                  ),
                ),
              ),
            );
          } catch (err) {
            emit(
              state.copyWith(
                mode: mode.copyWith(
                  results: PagingCache(
                    status: StateStatus.error,
                    error: err,
                    errorMessage: err.toString(),
                  ),
                ),
              ),
            );
          }
        }
        break;
    }
  }

  Future<void> _retryLoadWorkoutPlans() async {
    final browse = _ensureBrowse();
    final key = browse.currentKey;
    final feeds = Map<FeedKey, PagingCache<WorkoutPlanEntity>>.from(
      browse.feeds,
    );
    feeds[key] = const PagingCache(status: StateStatus.loading);
    final pre = browse.copyWith(feeds: feeds);
    emit(state.copyWith(mode: pre, lastBrowse: pre));
    try {
      final page1 = await _getWorkoutPlanBasedOnFeedKind(key.kind, 1);
      feeds[key] = feeds[key]!.copyWith(
        items: page1,
        hasMore: page1.length >= 6,
        nextPage: page1.length >= 6 ? 2 : 1,
        status: StateStatus.success,
      );
      final after = browse.copyWith(feeds: feeds);
      emit(state.copyWith(mode: after, lastBrowse: after));
    } catch (err) {
      feeds[key] = feeds[key]!.copyWith(
        status: StateStatus.error,
        error: err,
        errorMessage: err.toString(),
      );
      final after = browse.copyWith(feeds: feeds);
      emit(state.copyWith(mode: after, lastBrowse: after));
    }
  }

  // Helpers
  BrowseMode _ensureBrowse() {
    final browse = _asBrowse(state.mode) ?? state.lastBrowse;
    return browse;
  }

  BrowseMode? _asBrowse(ViewMode mode) => mode is BrowseMode ? mode : null;

  Future<List<WorkoutPlanEntity>> _getWorkoutPlanBasedOnFeedKind(
    IFeedKind feedKind,
    int page,
  ) async {
    late List<WorkoutPlanEntity> workoutPlans;

    switch (feedKind) {
      case WorkoutFeedKind.all:
        workoutPlans = await workoutPlanRepository.getAllWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case WorkoutFeedKind.recommended:
        workoutPlans = await workoutPlanRepository.getRecommendedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case WorkoutFeedKind.popular:
        workoutPlans = await workoutPlanRepository.getPopularWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
      case WorkoutFeedKind.active:
        final activeWorkoutPlan = await workoutPlanRepository
            .getActiveWorkoutPlans(page: page, limit: 6);
        workoutPlans = activeWorkoutPlan
            .map((aw) => aw.workoutPlanEntity)
            .toList();
        break;
      case WorkoutFeedKind.completed:
        workoutPlans = await workoutPlanRepository.getCompletedWorkoutPlans(
          page: page,
          limit: 6,
        );
        break;
    }
    return workoutPlans;
  }
}
