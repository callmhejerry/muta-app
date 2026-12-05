import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/coach_plans_repository.dart';
import 'coach_workout_plans_state.dart';

class CoachClientPickerCubit extends Cubit<CoachClientPickerState> {
  CoachClientPickerCubit(this._repository, List<String> initiallySelected)
    : super(CoachClientPickerState(selected: initiallySelected.toSet()));

  final CoachPlansRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final clients = await _repository.clients();
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, clients: clients));
    } catch (error) {
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
    }
  }

  void select(String id, bool selected) {
    final selection = {...state.selected};
    if (selected) {
      selection.add(id);
    } else {
      selection.remove(id);
    }
    emit(state.copyWith(selected: selection));
  }
}
