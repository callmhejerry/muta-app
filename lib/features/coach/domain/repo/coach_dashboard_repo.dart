import 'package:muta_app/features/coach/data/datasources/coach_dashboard_datasource.dart';
import 'package:muta_app/features/coach/domain/entity/today_activity_entity.dart';

abstract class ICoachDashboardRepository {
  Future<TodaysActivityEntity> getTodaysActivity();
}

class CoachDashboardRepositoryImpl implements ICoachDashboardRepository {
  final CoachDashboardDatasource dashboardDatasource;

  CoachDashboardRepositoryImpl({required this.dashboardDatasource});

  @override
  Future<TodaysActivityEntity> getTodaysActivity() async {
    final response = await dashboardDatasource.getEngagements();
    return response.toTodaysActivity();
  }
}
