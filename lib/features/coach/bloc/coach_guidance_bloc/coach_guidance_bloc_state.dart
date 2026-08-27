import 'package:muta_app/core/enums/state_status.dart';

import '../../domain/entities/coach_guidance_entity.dart';

class CoachGuidanceBlocState {
  final List<CoachGuidanceEntity>? guidances;
  final StateStatus getCoachGuidanceStatus;
  final StateStatus markGuidanceAsSeenStatus;
  final StateStatus createGuidanceStatus;
  final dynamic error;
  final String? errorMessage;

  CoachGuidanceBlocState({
    required this.error,
    required this.errorMessage,
    required this.guidances,
    required this.getCoachGuidanceStatus,
    required this.markGuidanceAsSeenStatus,
    required this.createGuidanceStatus,
  });

  CoachGuidanceBlocState copyWith({
    List<CoachGuidanceEntity>? guidances,
    StateStatus? getCoachGuidanceStatus,
    StateStatus? markGuidanceAsSeenStatus,
    StateStatus? createGuidanceStatus,
    dynamic error,
    String? errorMessage,
  }) {
    return CoachGuidanceBlocState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      guidances: guidances ?? this.guidances,
      getCoachGuidanceStatus:
          getCoachGuidanceStatus ?? this.getCoachGuidanceStatus,
      createGuidanceStatus: createGuidanceStatus ?? this.createGuidanceStatus,
      markGuidanceAsSeenStatus:
          markGuidanceAsSeenStatus ?? this.markGuidanceAsSeenStatus,
    );
  }
}
