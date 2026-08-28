import 'package:muta_app/shared_features/coach/data/datasources/coach_dashboard_datasource.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_performance_entity.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_stats.dart';
import 'package:muta_app/shared_features/coach/domain/entities/today_activity_entity.dart';

abstract class ICoachDashboardRepository {
  Future<TodaysActivityEntity> getTodaysActivity();
  Future<CoachStats> getCoachStats({required StatsDay selectedPeriod});
  Future<CoachPerformanceEntity> getCoachPerformance();
}

class CoachDashboardRepositoryImpl implements ICoachDashboardRepository {
  final CoachDashboardDatasource dashboardDatasource;

  CoachDashboardRepositoryImpl({required this.dashboardDatasource});

  @override
  Future<TodaysActivityEntity> getTodaysActivity() async {
    final response = await dashboardDatasource.getEngagements();
    return response.toTodaysActivity();
  }

  @override
  Future<CoachStats> getCoachStats({required StatsDay selectedPeriod}) async {
    final response = await dashboardDatasource.getCoachStats(
      selectedPeriod: selectedPeriod.name,
    );
    return CoachStats(
      audioCalls: response[selectedPeriod.name]['audioCalls'],
      chats: response[selectedPeriod.name]['chats'],
      clients: response[selectedPeriod.name]['clients'],
      statsDay: selectedPeriod,
      totalAudioCalls: response['totalAudioCalls'],
      totalChats: response['totalChats'],
      totalSubs: response['totalSubs'],
      totalVideoCalls: response['totalVideoCalls'],
      vidoeCalls: response[selectedPeriod.name]['videoCalls'],
    );
  }

  @override
  Future<CoachPerformanceEntity> getCoachPerformance() async {
    final response = await dashboardDatasource.getCoachPerformance();
    return CoachPerformanceEntity(
      lastWeek: Map<String, num>.from(response['lastWeek']),
      thisWeek: Map<String, num>.from(response['thisWeek']),
    );
  }
}
