import 'package:muta_app/features/coach/domain/entity/coach_stats.dart';

sealed class CoachStatsBlocEvent {}

class GetCoachStats extends CoachStatsBlocEvent {
  final StatsDay statsDay;
  final bool forceGet;
  GetCoachStats({required this.statsDay, this.forceGet = false});
}
