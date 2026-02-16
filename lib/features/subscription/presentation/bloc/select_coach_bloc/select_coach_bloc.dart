import 'package:bloc/bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';

import 'select_coach_bloc_event.dart';
import 'select_coach_bloc_state.dart';

class SelectCoachBloc extends Bloc<SelectCoachBlocEvent, SelectCoachBlocState> {
  final ISubscriptionRepository subscriptionRepository;

  SelectCoachBloc({required this.subscriptionRepository})
    : super(SelectCoachInitialState()) {
    on<SelectCoachLoadInitialCoaches>(_loadInitialCoaches);
    on<SelectCoachLoadMoreCoaches>(_loadMoreCoaches);
  }

  void _loadInitialCoaches(
    SelectCoachLoadInitialCoaches event,
    Emitter<SelectCoachBlocState> emit,
  ) async {
    if (state is SelectCoachLoadingState) return;
    try {
      emit(SelectCoachLoadingState());
      final int page = 1;
      final int limit = 12;
      final coaches = await subscriptionRepository.getCoaches(
        limit: limit,
        page: page,
      );
      emit(
        SelectCoachLoadedState(
          coaches: coaches,
          hasMore: coaches.length >= limit,
          page: page,
          stateStatus: .success,
        ),
      );
    } catch (e) {
      emit(SelectCoachErrorState(errorMessage: e.toString()));
    }
  }

  void _loadMoreCoaches(
    SelectCoachLoadMoreCoaches event,
    Emitter<SelectCoachBlocState> emit,
  ) async {
    if (state is! SelectCoachLoadedState) return;
    final loadedState = state as SelectCoachLoadedState;

    try {
      emit(loadedState.copyWith(stateStatus: .loading));
      final page = loadedState.page + 1;
      final limit = 12;
      final coaches = await subscriptionRepository.getCoaches(
        page: page,
        limit: limit,
      );
      final allCoaches = [...loadedState.coaches, ...coaches];
      emit(
        loadedState.copyWith(
          coaches: allCoaches,
          hasMore: coaches.length >= limit,
          page: page,
          stateStatus: .success,
        ),
      );
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }
}
