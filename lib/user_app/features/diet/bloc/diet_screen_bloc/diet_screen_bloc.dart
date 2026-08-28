import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/feed_key.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

enum DietFeedKind implements IFeedKind {
  all,
  recommended,
  popular,
  active,
  completed;

  String get name {
    switch (this) {
      case DietFeedKind.recommended:
        return 'Recommended For You';
      case DietFeedKind.popular:
        return 'Popular Diet Plans';
      case DietFeedKind.active:
        return 'Active Diet Plans';
      case DietFeedKind.completed:
        return 'Completed Diet Plans';
      case DietFeedKind.all:
        return 'All Diet Plans';
    }
  }
}

class DietScreenBloc extends Cubit<DietScreenBlocState> {
  final IDietRepository dietRepository;
  DietScreenBloc({required this.dietRepository}) : super(_initial());

  static DietScreenBlocState _initial() {
    final defaultKey = FeedKey(DietFeedKind.recommended, SortOrder.asc);
    final browse = BrowseMode(
      currentKey: defaultKey,
      feeds: {defaultKey: const PagingCache(status: StateStatus.initial)},
    );
    return DietScreenBlocState(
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
      final items = await dietRepository.getDietCategories();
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
      final items = await dietRepository.getActiveDietPlans(limit: 6, page: 1);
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

  Future<void> loadDietPlans({DietFeedKind? dietFeedKind}) async {
    var browse = _asBrowse(state.mode);
    if (browse != null) {
      final key = dietFeedKind != null
          ? FeedKey(dietFeedKind, SortOrder.asc)
          : browse.currentKey;
      browse = dietFeedKind != null
          ? BrowseMode(
              currentKey: key,
              feeds: {key: PagingCache(status: StateStatus.initial)},
            )
          : browse;

      try {
        if (browse.feeds[key]?.status == StateStatus.loading) return;
        if (browse.feeds[key]?.items == null ||
            browse.feeds[key]!.items.isEmpty) {
          emit(
            state.copyWith(
              mode: browse.copyWith(
                feeds: browse.feeds.map(
                  (k, v) => MapEntry(
                    k,
                    k == key
                        ? const PagingCache(status: StateStatus.loading)
                        : v,
                  ),
                ),
              ),
              lastBrowse: browse,
            ),
          );
        }

        final page1 = await _getDietPlanBasedOnFeedKind(key.kind, 1);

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

  Future<void> loadDietScreen({
    DietFeedKind? dietFeedKind,
    bool shouldLoadOngoingPlans = true,
  }) async {
    unawaited(loadCategories());
    if (shouldLoadOngoingPlans) unawaited(loadOngoingPlans());

    await loadDietPlans(dietFeedKind: dietFeedKind);
  }

  Future<void> selectDietCategory(IFeedKind feedKind) async {
    final browse = _ensureBrowse();
    final key = FeedKey(feedKind, browse.currentKey.sort);
    var feeds = Map<FeedKey, PagingCache<DietPlanEntity>>.from(browse.feeds);

    if (!feeds.containsKey(key)) {
      feeds[key] = const PagingCache(status: StateStatus.loading);
      final newBrowse = BrowseMode(currentKey: key, feeds: feeds);
      emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));

      try {
        final page1 = await _getDietPlanBasedOnFeedKind(key.kind, 1);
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
        feeds[key] = feeds[key]!.copyWith(
          status: StateStatus.error,
          error: err,
          errorMessage: err.toString(),
        );
        final after = BrowseMode(currentKey: key, feeds: feeds);
        emit(state.copyWith(mode: after, lastBrowse: after));
      }
    } else {
      final newBrowse = BrowseMode(currentKey: key, feeds: feeds);
      emit(state.copyWith(mode: newBrowse, lastBrowse: newBrowse));
    }
  }

  void sortByNumberOfUser(SortOrder order) {
    final browse = _ensureBrowse();
    final key = FeedKey(browse.currentKey.kind, order);
    final currentKey = browse.currentKey;

    var feeds = Map<FeedKey, PagingCache<DietPlanEntity>>.from(browse.feeds);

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

    var feeds = Map<FeedKey, PagingCache<DietPlanEntity>>.from(browse.feeds);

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
      final cache = mode.feeds[key] ?? const PagingCache<DietPlanEntity>();
      if (!cache.hasMore ||
          cache.isLoadingMore ||
          cache.status == StateStatus.loading) {
        return;
      }

      final feeds = Map<FeedKey, PagingCache<DietPlanEntity>>.from(mode.feeds);
      feeds[key] = cache.copyWith(isLoadingMore: true);
      final pre = mode.copyWith(feeds: feeds);
      emit(state.copyWith(mode: pre, lastBrowse: pre));
      try {
        final page = await _getDietPlanBasedOnFeedKind(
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
        final page = await dietRepository.searchDietPlanByName(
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

  Future<void> searchForADietPlanByName({required String name}) async {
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

      final searchResults = await dietRepository.searchDietPlanByName(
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
        _retryLoadDietPlans();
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
            final page1 = await dietRepository.searchDietPlanByName(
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

  Future<void> _retryLoadDietPlans() async {
    final browse = _ensureBrowse();
    final key = browse.currentKey;
    final feeds = Map<FeedKey, PagingCache<DietPlanEntity>>.from(browse.feeds);
    feeds[key] = const PagingCache(status: StateStatus.loading);
    final pre = browse.copyWith(feeds: feeds);
    emit(state.copyWith(mode: pre, lastBrowse: pre));
    try {
      final page1 = await _getDietPlanBasedOnFeedKind(key.kind, 1);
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

  Future<List<DietPlanEntity>> _getDietPlanBasedOnFeedKind(
    IFeedKind feedKind,
    int page,
  ) async {
    late List<DietPlanEntity> dietPlans;

    switch (feedKind) {
      case DietFeedKind.all:
        dietPlans = await dietRepository.getAllDietPlans(page: page, limit: 6);
        break;
      case DietFeedKind.recommended:
        dietPlans = await dietRepository.getRecommendedDietPlans(
          page: page,
          limit: 6,
        );
        break;
      case DietFeedKind.popular:
        dietPlans = await dietRepository.getPopularDietPlans(
          page: page,
          limit: 6,
        );
        break;
      case DietFeedKind.active:
        dietPlans = (await dietRepository.getActiveDietPlans(
          page: page,
          limit: 6,
        )).map((activeDietPlan) => activeDietPlan.dietPlan).toList();
        break;
      case DietFeedKind.completed:
        dietPlans = await dietRepository.getCompletedDietPlans(
          page: page,
          limit: 6,
        );
        break;
    }
    return dietPlans;
  }
}
