import 'package:muta_app/core/enums/state_status.dart';

class RecommendDietBlocState {
  final String? dietId;
  final String? userId;
  final StateStatus stateStatus;
  final String? errorMessage;

  RecommendDietBlocState({
    required this.errorMessage,
    required this.stateStatus,
    required this.userId,
    required this.dietId,
  });

  RecommendDietBlocState copyWith({
    String? errorMessage,
    StateStatus? stateStatus,
    String? userId,
    String? dietId,
  }) {
    return RecommendDietBlocState(
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      userId: userId,
      dietId: dietId,
    );
  }
}
