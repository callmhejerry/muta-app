import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/forum/entity/forum_search_result_entity.dart';

class ForumSearchBlocState {
  final StateStatus stateStatus;
  final List<ForumSearchResultEntity>? searchResult;
  final String? errorMessage;

  ForumSearchBlocState({
    required this.errorMessage,
    required this.searchResult,
    required this.stateStatus,
  });

  ForumSearchBlocState copyWith({
    StateStatus? stateStatus,
    List<ForumSearchResultEntity>? searchResults,
    String? errorMessage,
  }) {
    return ForumSearchBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      searchResult: searchResults ?? searchResult,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
