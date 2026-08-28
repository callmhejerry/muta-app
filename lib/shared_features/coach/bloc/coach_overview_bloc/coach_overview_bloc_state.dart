import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';
import 'package:muta_app/shared_features/coach/domain/entities/today_activity_entity.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';

class CoachOverviewBlocState {
  final HealthNuggetEntity? healthNuggetEntity;

  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;

  CoachOverviewBlocState({
    required this.healthNuggetEntity,

    required this.stateStatus,
    required this.error,
    required this.errorMessage,
  });

  CoachOverviewBlocState copyWith({
    HealthNuggetEntity? healthNuggetEntity,
    TodaysActivityEntity? todaysActivity,
    List<CallHistoryEntity>? missedVideoCall,
    List<CallHistoryEntity>? missedAudoCall,
    String? errorMessage,
    dynamic error,
    StateStatus? stateStatus,
  }) {
    return CoachOverviewBlocState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      healthNuggetEntity: healthNuggetEntity ?? this.healthNuggetEntity,
    );
  }
}
