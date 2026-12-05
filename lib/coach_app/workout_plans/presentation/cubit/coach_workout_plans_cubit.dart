import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';

import '../../data/coach_plan_models.dart';
import '../../data/coach_plans_repository.dart';
import 'coach_workout_plans_state.dart';

class CoachWorkoutPlansCubit extends Cubit<CoachWorkoutPlansState> {
  CoachWorkoutPlansCubit(this._repository)
    : super(const CoachWorkoutPlansState());

  final CoachPlansRepository _repository;
  int _loadRequest = 0;

  CoachPlanDraft draftFor(CoachPlanSummary plan) => _repository.draftFor(plan);

  Future<void> load() async {
    final request = ++_loadRequest;
    emit(state.copyWith(status: StateStatus.loading, errorMessage: null));
    try {
      final plans = await _repository.myPlans();
      if (isClosed || request != _loadRequest) return;
      emit(state.copyWith(status: StateStatus.success, plans: plans));
    } catch (error) {
      if (isClosed || request != _loadRequest) return;
      emit(
        state.copyWith(
          status: StateStatus.error,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> share(String id, List<String> clients) async {
    if (clients.isEmpty) return;
    await _mutate(
      () => _repository.assign(id, clients),
      failureTitle: 'Could not share plan',
      success: 'Plan shared with ${clients.length} client(s)',
    );
  }

  Future<void> delete(String id) => _mutate(
    () => _repository.delete(id),
    failureTitle: 'Could not delete plan',
  );

  Future<void> _mutate(
    Future<void> Function() action, {
    required String failureTitle,
    String? success,
  }) async {
    if (state.isMutating) return;
    emit(state.copyWith(isMutating: true, notice: null));
    try {
      await action();
      if (isClosed) return;
      if (success != null) {
        emit(
          state.copyWith(
            notice: WorkoutPlanNotice(WorkoutPlanNoticeKind.success, success),
          ),
        );
      }
      await load();
    } catch (error, stackTrace) {
      if (isClosed) return;
      emit(
        state.copyWith(
          notice: WorkoutPlanNotice.failure(failureTitle, error, stackTrace),
        ),
      );
    } finally {
      if (!isClosed) emit(state.copyWith(isMutating: false));
    }
  }
}
