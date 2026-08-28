import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_stats.dart';

class CoachStatsBlocState {
  final Map<StatsDay, Loadable<CoachStats>> stats;
  final StatsDay selectedStatDay;

  CoachStatsBlocState({required this.selectedStatDay, required this.stats});

  CoachStatsBlocState copyWith({
    StatsDay? selectedStatDay,
    Map<StatsDay, Loadable<CoachStats>>? stats,
  }) {
    return CoachStatsBlocState(
      selectedStatDay: selectedStatDay ?? this.selectedStatDay,
      stats: stats ?? this.stats,
    );
  }
}
