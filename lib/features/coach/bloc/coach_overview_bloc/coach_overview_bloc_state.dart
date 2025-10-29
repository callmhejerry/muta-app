import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/calls/domain/entity/call_history_entity.dart';
import 'package:muta_app/features/coach/domain/entity/today_activity_entity.dart';
import 'package:muta_app/features/home/entities/health_nugget_entity.dart';

class CoachOverviewBlocState {
  final HealthNuggetEntity? healthNuggetEntity;
  final TodaysActivityEntity? todaysActivity;
  final List<CallHistoryEntity>? missedVideoCall;
  final List<CallHistoryEntity>? missedAudoCall;

  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;

  CoachOverviewBlocState({
    required this.healthNuggetEntity,
    required this.missedAudoCall,
    required this.missedVideoCall,
    required this.todaysActivity,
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
      missedAudoCall: missedAudoCall ?? this.missedAudoCall,
      missedVideoCall: missedVideoCall ?? this.missedVideoCall,
      todaysActivity: todaysActivity ?? this.todaysActivity,
    );
  }
}
