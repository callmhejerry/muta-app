import 'package:bloc/bloc.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_stats.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_dashboard_repo.dart';

import 'coach_stats_bloc_event.dart';
import 'coach_stats_bloc_state.dart';

class CoachStatsBloc extends Bloc<CoachStatsBlocEvent, CoachStatsBlocState> {
  final ICoachDashboardRepository coachDashboardRepository;

  CoachStatsBloc({required this.coachDashboardRepository})
    : super(CoachStatsBlocState(selectedStatDay: .today, stats: {})) {
    on<GetCoachStats>(_getCoachStats);
  }

  void _getCoachStats(
    GetCoachStats event,
    Emitter<CoachStatsBlocState> emit,
  ) async {
    Map<StatsDay, Loadable<CoachStats>> stats = state.stats;
    Loadable<CoachStats>? dayStat = stats[event.statsDay];

    if (dayStat != null && dayStat.status == .loading) {
      emit(state.copyWith(selectedStatDay: event.statsDay));
      return;
    }

    if (dayStat != null && dayStat.data != null && !event.forceGet) {
      emit(state.copyWith(selectedStatDay: event.statsDay));
      return;
    }

    try {
      dayStat = Loadable(status: .loading);
      stats[event.statsDay] = dayStat;

      emit(state.copyWith(stats: stats, selectedStatDay: event.statsDay));

      final response = await coachDashboardRepository.getCoachStats(
        selectedPeriod: event.statsDay,
      );

      dayStat = dayStat.copy(status: .success, data: response);
      stats[event.statsDay] = dayStat;

      emit(state.copyWith(stats: stats));
    } catch (e) {
      dayStat = dayStat!.copy(
        status: .success,
        error: e,
        errorMessage: e.toString(),
      );
      stats[event.statsDay] = dayStat;

      emit(state.copyWith(stats: stats));
    }
  }
}
