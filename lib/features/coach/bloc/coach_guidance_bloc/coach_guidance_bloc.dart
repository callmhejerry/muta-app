import 'package:bloc/bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc_event.dart';
import 'package:muta_app/features/coach/domain/entity/coach_guidance_entity.dart';

import '../../../../core/utils/app_logger.dart';
import '../../domain/repo/coach_guidance_repository.dart';
import 'coach_guidance_bloc_state.dart';

class CoachGuidanceBloc
    extends Bloc<CoachGuidanceBlocEvent, CoachGuidanceBlocState> {
  final CoachGuidanceRepository coachGuidanceRepository;

  CoachGuidanceBloc({required this.coachGuidanceRepository})
    : super(
        CoachGuidanceBlocState(
          error: null,
          errorMessage: null,
          guidances: null,
          getCoachGuidanceStatus: StateStatus.initial,
          createGuidanceStatus: StateStatus.initial,
          markGuidanceAsSeenStatus: StateStatus.initial,
        ),
      ) {
    on<GetCoachGuidanceEvent>(getCoachGuidance);
    on<UpdateCoachGuidanceEvent>(updateCoachGuidance);
    on<MarkCoachGuidanceAsSeenEvent>(markAsSeen);
    on<MarkCoachGuidanceAsDoneEvent>(markAsDone);
    on<SendCoachGuidanceEvent>(createGuidance);
    on<ResendCoachGuidanceEvent>(resendGuidance);
  }

  void resendGuidance(
    ResendCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final guidance = event.guidance;
    guidance.updateStatus(.sending, null);
    try {
      final newGuidance = await coachGuidanceRepository.createCoachGuidance(
        message: guidance.text,
        userId: event.userId,
      );
      newGuidance.updateStatus(.sent, null);
      guidance.updateDateId(newGuidance.id);
    } catch (e, s) {
      guidance.updateStatus(.failed, 'create');
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }

  void getCoachGuidance(
    GetCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    if (state.getCoachGuidanceStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(getCoachGuidanceStatus: StateStatus.loading));
      final guidances = await coachGuidanceRepository.getCoachGuidance();
      final sortedGuidances = guidances.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      emit(
        state.copyWith(
          getCoachGuidanceStatus: StateStatus.success,
          guidances: sortedGuidances,
        ),
      );
    } catch (e, s) {
      AppLogger.e('Failed to get coach guidance', e, s);
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          getCoachGuidanceStatus: StateStatus.error,
        ),
      );
    }
  }

  void updateCoachGuidance(
    UpdateCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final guidance = event.guidance;

    guidance.updateText(event.message, DateTime.now());
    guidance.updateStatus(.sending, null);

    try {
      await coachGuidanceRepository.updateCoachGuidance(
        coachGuidanceId: guidance.id,
        message: event.message,
      );
      guidance.updateStatus(.sent, null);
    } catch (e, s) {
      guidance.updateStatus(.failed, "update");
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }

  void markAsSeen(
    MarkCoachGuidanceAsSeenEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    if (state.markGuidanceAsSeenStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(markGuidanceAsSeenStatus: StateStatus.loading));
      await coachGuidanceRepository.markCoachGuidanceAsSeen(
        coachGuidanceId: event.guidance.id,
      );
      emit(state.copyWith(markGuidanceAsSeenStatus: StateStatus.success));
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(state.copyWith(markGuidanceAsSeenStatus: StateStatus.initial));
    }
  }

  void markAsDone(
    MarkCoachGuidanceAsDoneEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final guidance = event.coachGuidanceEntity;
    final previousStatus = guidance.status;
    guidance.updateStatus(.sending, null);
    try {
      await coachGuidanceRepository.markCoachGuidanceAsDone(
        coachGuidanceId: event.coachGuidanceEntity.id,
      );
      guidance.updateStatus(.done, null);
    } catch (e, s) {
      guidance.updateStatus(previousStatus, "markAsDone");
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }

  void createGuidance(
    SendCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final guidance = CoachGuidanceEntity(
      createdAt: DateTime.now(),
      id: 'temp-id-${DateTime.now().millisecondsSinceEpoch}',
      status: .sending,
      text: event.message,
    );

    final guidances = [
      guidance,
      if (state.guidances != null) ...state.guidances!,
    ];
    try {
      emit(state.copyWith(guidances: guidances));

      final guidance = await coachGuidanceRepository.createCoachGuidance(
        message: event.message,
        userId: event.userId,
      );

      guidance.updateStatus(.sent, null);
      guidance.updateDateId(guidance.id);
    } catch (e, s) {
      guidance.updateStatus(.failed, "create");
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }
}
