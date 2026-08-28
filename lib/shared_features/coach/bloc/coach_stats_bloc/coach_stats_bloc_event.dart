import 'package:muta_app/shared_features/coach/domain/entities/coach_stats.dart';

sealed class CoachStatsBlocEvent {}

class GetCoachStats extends CoachStatsBlocEvent {
  final StatsDay statsDay;
  final bool forceGet;
  GetCoachStats({required this.statsDay, this.forceGet = false});
}
