import 'package:muta_app/core/enums/state_status.dart';

class ScheduleCallBlocState {
  final StateStatus stateStatus;
  final StateStatus getScheduledCallsStatus;
  final List<dynamic> scheduledCalls;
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
    List<dynamic>? scheduledCalls,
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
