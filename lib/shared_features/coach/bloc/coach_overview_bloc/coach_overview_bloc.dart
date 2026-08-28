import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_dashboard_repo.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';

import 'coach_overview_bloc_state.dart';

class CoachOverviewBloc extends Cubit<CoachOverviewBlocState> {
  final IHealthNuggetRepository healthNuggetRepository;
  final ICallRepository callRepository;
  final ICoachDashboardRepository coachDashboardRepository;

  CoachOverviewBloc({
    required this.coachDashboardRepository,
    required this.healthNuggetRepository,
    required this.callRepository,
  }) : super(
         CoachOverviewBlocState(
           healthNuggetEntity: null,
           error: null,
           errorMessage: null,
           stateStatus: StateStatus.initial,
         ),
       );

  Future<void> loadHomeScreen() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      await Future.wait([fetchHeathNugget()]);
      emit(state.copyWith(stateStatus: StateStatus.success));
    } catch (e, stackTrace) {
      if (state.healthNuggetEntity == null) {
        emit(
          state.copyWith(
            stateStatus: StateStatus.error,
            error: e,
            errorMessage: e.toString(),
          ),
        );
      } else {
        showErrorMessage(
          e.toString(),
          title: "Opps something went wrong",
          error: e,
          stackTrace: stackTrace,
        );
        emit(state.copyWith(stateStatus: StateStatus.initial));
      }
    }
  }

  Future<void> fetchHeathNugget() async {
    final healthNugget = await healthNuggetRepository.getHealthNugget();
    emit(state.copyWith(healthNuggetEntity: healthNugget));
  }

  Future<void> fetchMissedCalls(CallType callType) async {
    final missedCall = await callRepository.getMissedCalls(callType: callType);
    if (missedCall.isEmpty) return;
    if (callType == CallType.audio) {
      emit(state.copyWith(missedAudoCall: missedCall));
    } else {
      emit(state.copyWith(missedVideoCall: missedCall));
    }
  }

  Future<void> fetchTodayActivity() async {
    final todaysActivity = await coachDashboardRepository.getTodaysActivity();
    emit(state.copyWith(todaysActivity: todaysActivity));
  }
}
