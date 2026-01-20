import 'package:muta_app/core/enums/state_status.dart';

class CoachPerformanceBlocState {
  final StateStatus stateStatus;
  final String? errorMessage;
  final List<(int, double)> lastWeekPerformance;
  final List<(int, double)> thisWeekPerformance;

  CoachPerformanceBlocState({
    required this.errorMessage,
    required this.lastWeekPerformance,
    required this.stateStatus,
    required this.thisWeekPerformance,
  });

  CoachPerformanceBlocState copyWith({
    StateStatus? stateStatus,
    String? errorMessage,
    List<(int, double)>? lastWeekPerformance,
    List<(int, double)>? thisWeekPerformance,
  }) {
    return CoachPerformanceBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      lastWeekPerformance: lastWeekPerformance ?? this.lastWeekPerformance,
      stateStatus: stateStatus ?? this.stateStatus,
      thisWeekPerformance: thisWeekPerformance ?? this.thisWeekPerformance,
    );
  }
}
