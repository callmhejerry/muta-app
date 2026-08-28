import '../../domain/entities/coach_guidance_entity.dart';

sealed class CoachGuidanceBlocEvent {}

class SendCoachGuidanceEvent extends CoachGuidanceBlocEvent {
  final String message;
  final String userId;

  SendCoachGuidanceEvent({required this.message, required this.userId});
}

class GetCoachGuidanceEvent extends CoachGuidanceBlocEvent {}

class UpdateCoachGuidanceEvent extends CoachGuidanceBlocEvent {
  final String message;
  final CoachGuidanceEntity guidance;
  UpdateCoachGuidanceEvent({required this.message, required this.guidance});
}

class MarkCoachGuidanceAsSeenEvent extends CoachGuidanceBlocEvent {
  final CoachGuidanceEntity guidance;

  MarkCoachGuidanceAsSeenEvent({required this.guidance});
}

class MarkCoachGuidanceAsDoneEvent extends CoachGuidanceBlocEvent {
  final CoachGuidanceEntity coachGuidanceEntity;

  MarkCoachGuidanceAsDoneEvent({required this.coachGuidanceEntity});
}

class ResendCoachGuidanceEvent extends CoachGuidanceBlocEvent {
  final CoachGuidanceEntity guidance;
  final String userId;

  ResendCoachGuidanceEvent({required this.guidance, required this.userId});
}
