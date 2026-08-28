import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_entity.dart';

sealed class SelectCoachBlocState {}

class SelectCoachInitialState extends SelectCoachBlocState {}

class SelectCoachLoadingState extends SelectCoachBlocState {}

class SelectCoachLoadedState extends SelectCoachBlocState {
  final List<CoachEntity> coaches;
  final StateStatus stateStatus;
  final bool hasMore;
  final int page;

  SelectCoachLoadedState({
    required this.coaches,
    required this.hasMore,
    required this.page,
    required this.stateStatus,
  });

  SelectCoachLoadedState copyWith({
    List<CoachEntity>? coaches,
    StateStatus? stateStatus,
    bool? hasMore,
    int? page,
  }) {
    return SelectCoachLoadedState(
      coaches: coaches ?? this.coaches,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}

class SelectCoachErrorState extends SelectCoachBlocState {
  final String errorMessage;
  SelectCoachErrorState({required this.errorMessage});
}
