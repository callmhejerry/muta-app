import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/calls/bloc/call_history_bloc/call_history_bloc_state.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';

class CallHistoryBloc extends Cubit<CallHistoryBlocState> with HydratedMixin {
  final ICallRepository callRepository;
  CallHistoryBloc({required this.callRepository})
    : super(
        CallHistoryBlocState(
          callHistories: null,
          error: null,
          errorMessage: null,
          stateStatus: StateStatus.initial,
        ),
      ) {
    hydrate();
  }

  Future<void> markCallsAsRead() async {
    try {
      await callRepository.markCallsAsRead();
    } catch (_) {}
  }

  Future<void> getCallHistory() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final callHistory = await callRepository.getCallHistory();
      emit(
        state.copyWith(
          callHistories: callHistory,
          stateStatus: StateStatus.success,
        ),
      );
      markCallsAsRead();
    } catch (e, stackTrace) {
      if (state.callHistories == null) {
        if (isClosed) return;
        emit(
          state.copyWith(
            error: e,
            errorMessage: e.toString(),
            stateStatus: StateStatus.error,
          ),
        );
      } else {
        showErrorMessage(
          e.toString(),
          title: "Error",
          error: e,
          stackTrace: stackTrace,
        );
      }
    }
  }

  @override
  CallHistoryBlocState? fromJson(Map<String, dynamic> json) {
    if (json['callHistory'] != null) {
      return CallHistoryBlocState(
        callHistories: json['callHistory'],
        error: null,
        errorMessage: null,
        stateStatus: StateStatus.initial,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(CallHistoryBlocState state) {
    if (state.stateStatus == StateStatus.success) {
      return {
        'callHistory': state.callHistories?.map((ch) => ch.toJson()).toList(),
      };
    }
    return null;
  }
}
