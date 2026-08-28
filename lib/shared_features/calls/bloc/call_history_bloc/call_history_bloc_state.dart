import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_history_entity.dart';

class CallHistoryBlocState {
  final List<CallHistoryEntity>? callHistories;
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;

  CallHistoryBlocState({
    required this.callHistories,
    required this.error,
    required this.errorMessage,
    required this.stateStatus,
  });

  CallHistoryBlocState copyWith({
    List<CallHistoryEntity>? callHistories,
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return CallHistoryBlocState(
      callHistories: callHistories ?? this.callHistories,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
