import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/data/service/agora_service.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class CallBloc extends Cubit<CallBlocState> {
  final ICallRepository callRepository;
  final AgoraService agoraService;

  int? localUserId;
  int? remoteUserId;
  late final UserEntity currentUser;

  CallBloc({required this.callRepository, required this.agoraService})
    : super(
        CallBlocState(
          call: null,
          callState: CallState.unknown,
          callType: CallType.unknown,
          callRecipient: null,
          isMuted: false,
          isSpeakerOn: true,
          localAgoraUserId: null,
          localVideoWidget: null,
          remoteVideoWidget: null,
        ),
      ) {
    currentUser = sl.get<UserRepository>().user!;
  }

  Future<void> joinACall({required CallEntity call}) async {
    try {
      emit(
        state.copyWith(
          call: call,
          callRecipient: call.callInitiator,
          callState: CallState.joining,
          callType: call.callType,
        ),
      );

      CallEntity joinedCall = await callRepository.joinCall(call: call);
      if (joinedCall.token == null) {
        throw 'Token is unavailable';
      }
      await setupAgora(channelId: call.channelId, token: joinedCall.token!);

      emit(state.copyWith(callState: CallState.connected));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> makeVoiceCall({required CallUserEntity callRecipient}) async {
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.voice,
        ),
      );

      final permission = await agoraService.requestPermissionForVideoCall();

      if (!permission) {
        throw "Unable to make video call because permissions were denied";
      }

      final call = await callRepository.makeVoiceCall(
        callerId: currentUser.id,
        receiverId: callRecipient.userId,
      );

      if (call.token == null) throw "Token is unavailable";

      await setupAgora(channelId: call.channelId, token: call.token!);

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

      final permission = await agoraService.requestPermissionForVideoCall();

      if (!permission) {
        throw "Unable to make video call because permissions were denied";
      }

      final call = await callRepository.makeVoiceCall(
        receiverId: callRecipient.userId,
        callerId: currentUser.id,
      );

      if (call.token == null) throw "Token is unavailable";

      await setupAgora(channelId: call.channelId, token: call.token!);
      emit(state.copyWith(call: call));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> setupAgora({
    required String channelId,
    required String token,
  }) async {
    await agoraService.initializeEngine();
    await agoraService.initializeLocalView();
    agoraService.setupEventHandlers(
      onJoinChannelSuccess: (connection, _) {
        localUserId = connection.localUid;
      },
      onUserJoined: (connection, userId, _) {
        remoteUserId = userId;
      },
      onUserOffline:
          (connection, userId, UserOfflineReasonType userOfflineReasonType) {},
    );

    await agoraService.joinChannel(channelId: channelId, token: token, uid: 0);
  }

  Future<void> toggleMute() async {
    try {
      if (state.isMuted) {
        await agoraService.unmuteAudio();
      } else {
        agoraService.muteAudio();
      }
      emit(state.copyWith(isMuted: !state.isMuted));
    } catch (e) {
      if (e is AgoraRtcException) {
        showErrorMessage(e.message ?? "Unable to toggle mute");
      }
      showErrorMessage(e.toString());
    }
  }

  Future<void> toggleSpeaker() async {
    try {
      if (state.isSpeakerOn) {
        await agoraService.turnOffSpeaker();
      } else {
        await agoraService.turnOnSpeaker();
      }
      emit(state.copyWith(isSpeakerOn: !state.isSpeakerOn));
    } catch (e) {
      if (e is AgoraRtcException) {
        showErrorMessage(e.message ?? "Unable to toggle speaker");
      }
      showErrorMessage(e.toString());
    }
  }

  Future<void> endCall() async {
    if (state.call == null) return;
    try {
      await callRepository.endCall(call: state.call!);
      await agoraService.leaveChannel();
    } catch (e) {
      showErrorMessage(e.toString());
    } finally {
      emit(state.copyWith(callState: CallState.callEnded));
    }
  }
}
