import 'package:bloc/bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc_event.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_guidance_entity.dart';

import '../../../../core/utils/app_logger.dart';
import '../../domain/repositories/coach_guidance_repository.dart';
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

  void _updateGuidanceInState(
    CoachGuidanceEntity updatedGuidance,
    Emitter<CoachGuidanceBlocState> emit,
  ) {
    if (state.guidances == null) return;
    final updatedList = state.guidances!.map((g) {
      if (g.id == updatedGuidance.id ||
          g.previousAction == updatedGuidance.id) {
        return updatedGuidance;
      }
      return g;
    }).toList();
    emit(state.copyWith(guidances: updatedList));
  }

  void resendGuidance(
    ResendCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final guidanceId = event.guidance.id;
    final updatedGuidance = event.guidance.copyWith(
      status: CoachGuidanceStatus.sending,
      previousAction: null,
    );
    _updateGuidanceInState(updatedGuidance, emit);

    try {
      final newGuidance = await coachGuidanceRepository.createCoachGuidance(
        message: updatedGuidance.text,
        userId: event.userId,
      );

      final sentGuidance = updatedGuidance.copyWith(
        status: CoachGuidanceStatus.sent,
        id: newGuidance.id,
      );

      if (state.guidances != null) {
        final updatedList = state.guidances!.map((g) {
          if (g.id == guidanceId) {
            return sentGuidance;
          }
          return g;
        }).toList();
        emit(state.copyWith(guidances: updatedList));
      }
    } catch (e, s) {
      _updateGuidanceInState(
        updatedGuidance.copyWith(
          status: CoachGuidanceStatus.failed,
          previousAction: 'create',
        ),
        emit,
      );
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
    final updatedGuidance = event.guidance.copyWith(
      text: event.message,
      createdAt: DateTime.now(),
      status: CoachGuidanceStatus.sending,
      previousAction: null,
    );
    _updateGuidanceInState(updatedGuidance, emit);

    try {
      await coachGuidanceRepository.updateCoachGuidance(
        coachGuidanceId: updatedGuidance.id,
        message: event.message,
      );
      _updateGuidanceInState(
        updatedGuidance.copyWith(status: CoachGuidanceStatus.sent),
        emit,
      );
    } catch (e, s) {
      _updateGuidanceInState(
        updatedGuidance.copyWith(
          status: CoachGuidanceStatus.failed,
          previousAction: 'update',
        ),
        emit,
      );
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
    final previousStatus = event.coachGuidanceEntity.status;
    final updatedGuidance = event.coachGuidanceEntity.copyWith(
      status: CoachGuidanceStatus.sending,
      previousAction: null,
    );
    _updateGuidanceInState(updatedGuidance, emit);

    try {
      await coachGuidanceRepository.markCoachGuidanceAsDone(
        coachGuidanceId: event.coachGuidanceEntity.id,
      );
      _updateGuidanceInState(
        updatedGuidance.copyWith(status: CoachGuidanceStatus.done),
        emit,
      );
    } catch (e, s) {
      _updateGuidanceInState(
        updatedGuidance.copyWith(
          status: previousStatus,
          previousAction: 'markAsDone',
        ),
        emit,
      );
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }

  void createGuidance(
    SendCoachGuidanceEvent event,
    Emitter<CoachGuidanceBlocState> emit,
  ) async {
    final tempId = 'temp-id-${DateTime.now().millisecondsSinceEpoch}';
    final tempGuidance = CoachGuidanceEntity(
      createdAt: DateTime.now(),
      id: tempId,
      status: CoachGuidanceStatus.sending,
      text: event.message,
    );

    final guidances = [
      tempGuidance,
      if (state.guidances != null) ...state.guidances!,
    ];
    emit(state.copyWith(guidances: guidances));

    try {
      final newGuidance = await coachGuidanceRepository.createCoachGuidance(
        message: event.message,
        userId: event.userId,
      );

      if (state.guidances != null) {
        final updatedList = state.guidances!.map((g) {
          if (g.id == tempId) {
            return newGuidance.copyWith(status: CoachGuidanceStatus.sent);
          }
          return g;
        }).toList();
        emit(state.copyWith(guidances: updatedList));
      }
    } catch (e, s) {
      _updateGuidanceInState(
        tempGuidance.copyWith(
          status: CoachGuidanceStatus.failed,
          previousAction: 'create',
        ),
        emit,
      );
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }
}
