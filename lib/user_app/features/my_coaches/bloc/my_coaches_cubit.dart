import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';

import '../data/my_coach_model.dart';
import '../data/my_coaches_repository.dart';

class MyCoachesState {
  final StateStatus status;
  final MyCoachesResult? result;
  final String? errorMessage;
  final bool isMutating;

  const MyCoachesState({
    this.status = StateStatus.initial,
    this.result,
    this.errorMessage,
    this.isMutating = false,
  });

  List<MyCoachModel> get coaches => result?.coaches ?? const [];

  MyCoachesState copyWith({
    StateStatus? status,
    MyCoachesResult? result,
    String? errorMessage,
    bool? isMutating,
  }) {
    return MyCoachesState(
      status: status ?? this.status,
      result: result ?? this.result,
      errorMessage: errorMessage,
      isMutating: isMutating ?? this.isMutating,
    );
  }
}

class MyCoachesCubit extends Cubit<MyCoachesState> {
  final MyCoachesRepository repository;

  MyCoachesCubit({required this.repository}) : super(const MyCoachesState());

  Future<void> load() async {
    emit(state.copyWith(status: StateStatus.loading));
    try {
      final result = await repository.getMyCoaches();
      if (isClosed) return;
      emit(state.copyWith(status: StateStatus.success, result: result));
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(status: StateStatus.error, errorMessage: e.toString()),
      );
    }
  }

  /// Returns the chat room id on success, throws on failure.
  Future<String?> addCoach(String coachId) async {
    emit(state.copyWith(isMutating: true));
    try {
      final roomId = await repository.addCoach(coachId);
      await load();
      return roomId;
    } finally {
      if (!isClosed) emit(state.copyWith(isMutating: false));
    }
  }

  Future<void> removeCoach(String coachId) async {
    emit(state.copyWith(isMutating: true));
    try {
      await repository.removeCoach(coachId);
      await load();
    } finally {
      if (!isClosed) emit(state.copyWith(isMutating: false));
    }
  }
}
