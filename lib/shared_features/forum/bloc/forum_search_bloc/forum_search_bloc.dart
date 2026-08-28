import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_search_bloc/forum_search_bloc_state.dart';
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';

class ForumSearchBloc extends Cubit<ForumSearchBlocState> {
  final ForumRepository forumRepository;

  ForumSearchBloc({required this.forumRepository})
    : super(
        ForumSearchBlocState(
          errorMessage: null,
          searchResult: null,
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> search({
    required String roomId,
    required String searchQuery,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final searchResults = await forumRepository.searchForMessage(
        searchQuery: searchQuery,
        roomId: roomId,
      );

      emit(
        state.copyWith(
          stateStatus: searchResults.isEmpty
              ? StateStatus.empty
              : StateStatus.success,
          searchResults: searchResults,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.toString(),
          stateStatus: StateStatus.error,
        ),
      );
    }
  }
}
