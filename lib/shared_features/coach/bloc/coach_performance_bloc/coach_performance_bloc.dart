import 'package:bloc/bloc.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_dashboard_repo.dart';

import 'coach_performance_bloc_state.dart';

class CoachPerformanceBloc extends Cubit<CoachPerformanceBlocState> {
  final ICoachDashboardRepository coachDashboardRepository;
  CoachPerformanceBloc({required this.coachDashboardRepository})
    : super(
        CoachPerformanceBlocState(
          errorMessage: null,
          lastWeekPerformance: [],
          stateStatus: .initial,
          thisWeekPerformance: [],
        ),
      );

  Future<void> getPerformance() async {
    if (state.stateStatus == .loading) return;
    try {
      emit(state.copyWith(stateStatus: .loading));
      final performace = await coachDashboardRepository.getCoachPerformance();
      final List<(int, double)> thisWeekPerformance = [
        for (int i = 0; i < performace.thisWeek.length; i++)
          (i, performace.thisWeek.values.toList()[i].toDouble()),
      ];
      final List<(int, double)> lastWeek = [
        for (int i = 0; i < performace.lastWeek.length; i++)
          (i, performace.lastWeek.values.toList()[i].toDouble()),
      ];

      emit(
        state.copyWith(
          stateStatus: .success,
          lastWeekPerformance: lastWeek,
          thisWeekPerformance: thisWeekPerformance,
        ),
      );
    } catch (e) {
      emit(state.copyWith(stateStatus: .error, errorMessage: e.toString()));
    }
  }
}
