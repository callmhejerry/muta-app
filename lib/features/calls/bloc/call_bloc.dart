import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';

class CallBloc extends Cubit<CallBlocState> {
  final ICallRepository callRepository;
  CallBloc({required this.callRepository})
    : super(
        CallBlocState(
          call: null,
          callState: CallState.unknown,
          callType: CallType.unknown,
          callRecipient: null,
          isMuted: false,
          isSpeakerOn: true,
        ),
      );

  Future<void> makeVoiceCall({required CallUserEntity callRecipient}) async {
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.voice,
        ),
      );
      final call = await callRepository.makeVoiceCall();
      emit(state.copyWith(call: call));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> makeVideoCall({required CallUserEntity callRecipient}) async {
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.voice,
        ),
      );
      final call = await callRepository.makeVoiceCall();
      emit(state.copyWith(call: call));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> toggleMute() async {}
  Future<void> toggleSpeaker() async {}
}
