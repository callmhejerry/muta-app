import 'package:muta_app/core/enums/state_status.dart';

class ScheduleCallBlocState {
  final StateStatus stateStatus;
  ScheduleCallBlocState({required this.stateStatus});

  ScheduleCallBlocState copyWith({StateStatus? stateStatus}) {
    return ScheduleCallBlocState(stateStatus: stateStatus ?? this.stateStatus);
  }
}
