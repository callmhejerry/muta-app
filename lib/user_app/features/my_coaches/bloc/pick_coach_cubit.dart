import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';

import '../data/my_coach_model.dart';

class PickCoachState extends Equatable {
  const PickCoachState({
    this.status = StateStatus.loading,
    this.coaches = const [],
    this.errorMessage,
  });

  final StateStatus status;
  final List<MyCoachModel> coaches;
  final String? errorMessage;

  @override
  List<Object?> get props => [status, coaches, errorMessage];
}

class PickCoachCubit extends Cubit<PickCoachState> {
  PickCoachCubit(this._loadCoaches, Set<String> excludeIds)
    : _excludeIds = Set.unmodifiable(excludeIds),
      super(const PickCoachState());

  final Future<List<MyCoachModel>> Function() _loadCoaches;
  final Set<String> _excludeIds;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    emit(const PickCoachState());
    try {
      final coaches = await _loadCoaches();
      if (isClosed || request != _request) return;
      emit(
        PickCoachState(
          status: StateStatus.success,
          coaches: List.unmodifiable(
            coaches.where((coach) => !_excludeIds.contains(coach.id)),
          ),
        ),
      );
    } catch (error) {
      if (isClosed || request != _request) return;
      emit(
        PickCoachState(
          status: StateStatus.error,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
