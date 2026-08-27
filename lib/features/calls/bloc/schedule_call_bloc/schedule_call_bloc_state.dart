import 'package:muta_app/core/enums/state_status.dart';

import '../../domain/entities/scheduled_call_entity.dart';

class ScheduleCallBlocState {
  final StateStatus stateStatus;
  final StateStatus getScheduledCallsStatus;
  final List<ScheduledCallEntity> scheduledCalls;
  String? errorMessage;

  ScheduleCallBlocState({
    required this.stateStatus,
    required this.getScheduledCallsStatus,
    required this.scheduledCalls,
    this.errorMessage,
  });

  ScheduleCallBlocState copyWith({
    StateStatus? stateStatus,
    StateStatus? getScheduledCallsStatus,
    List<ScheduledCallEntity>? scheduledCalls,
    String? errorMessage,
  }) {
    return ScheduleCallBlocState(
      stateStatus: stateStatus ?? this.stateStatus,
      getScheduledCallsStatus:
          getScheduledCallsStatus ?? this.getScheduledCallsStatus,
      scheduledCalls: scheduledCalls ?? this.scheduledCalls,
      errorMessage: errorMessage,
    );
  }
}
