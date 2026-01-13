import 'package:muta_app/core/enums/state_status.dart';

class RecommendWorkoutBlocState {
  final String? workoutId;
  final String? userId;
  final StateStatus stateStatus;
  final String? errorMessage;

  RecommendWorkoutBlocState({
    required this.errorMessage,
    required this.stateStatus,
    required this.userId,
    required this.workoutId,
  });

  RecommendWorkoutBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    String? userId,
    String? workoutId,
  }) {
    return RecommendWorkoutBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      userId: userId,
      workoutId: workoutId,
    );
  }
}
