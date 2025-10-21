import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/data/service/agora_service.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router.dart';

class CallBloc extends Cubit<CallBlocState> {
  final ICallRepository callRepository;
  final AgoraService agoraService;

  static const channelName = "testing";
  static const token =
      "007eJxTYOhyvN80cb30mXXnXwnEG2f4+8QwKrAwct3Oznx11W/x++MKDEapJmZmlkkGxqYWaSZGpqmW5kbJaSmpJpaJyYYpFimGHJ3fMxoCGRnOVpixMDJAIIjPzlCSWlySmZfOwAAAdEkgLA==";

  int? localUserId;
  int? remoteUserId;
  late UserEntity? currentUser;
  late StreamSubscription<CallEntity> acceptCallSub;
  late StreamSubscription<CallEntity> declineCallSub;
  late StreamSubscription<CallEntity> missedCallSub;

  CallBloc({required this.callRepository, required this.agoraService})
    : super(
        CallBlocState(
          call: null,
          callState: CallState.unknown,
          callType: CallType.unknown,
          callRecipient: null,
          isMuted: false,
          isSpeakerOn: false,
          localAgoraUserId: null,
          localVideoWidget: null,
          remoteVideoWidget: null,
        ),
      ) {
    sl.get<AuthRepository>().onStateChanged.listen((user) {
      currentUser = sl.get<UserRepository>().user;
    });

    acceptCallSub = CallNotificationService.onCallAccepted.listen((call) {
      joinACall(call: call);
    });

    declineCallSub = CallNotificationService.onCallDeclined.listen((call) {
      declineCall(call: call);
    });

    missedCallSub = CallNotificationService.onMissedCallStream.listen((call) {
      missCall(call: call);
    });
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

      switch (call.callType) {
        case CallType.audio:
          AppRouter.router.pushNamed(VoiceCallScreen.name);
          break;
        case CallType.video:
          AppRouter.router.pushNamed(VideoCallScreen.name);
          break;
        default:
          resetState();
          return;
      }

      await callRepository.joinCall(call: call);
      if (call.token == null) {
        throw 'Token is unavailable';
      }

      await setupAgora(
        agoraUid: call.agoraUid,
        channelId: call.channelId,
        token: call.token!,
        callType: call.callType,
      );

      emit(state.copyWith(callState: CallState.connected));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> makeVoiceCall({required CallUserEntity callRecipient}) async {
    if (currentUser == null) {
      showErrorMessage("Unable to make call. User not found");
      return;
    }

    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.audio,
        ),
      );

      final permission = await agoraService.requestPermissionForVideoCall();

      if (!permission) {
        throw "Unable to make video call because permissions were denied";
      }

      final call = await callRepository.makeVoiceCall(
        callerId: currentUser!.id,
        receiverId: callRecipient.userId,
      );

      if (call.token == null) throw "Token is unavailable";

      await setupAgora(
        channelId: call.channelId,
        agoraUid: call.agoraUid,
        token: call.token!,
        callType: CallType.audio,
      );

      emit(state.copyWith(call: call));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> makeVideoCall({required CallUserEntity callRecipient}) async {
    if (currentUser == null) {
      showErrorMessage("Unable to make call. User not found");
      return;
    }
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.video,
        ),
      );

      final permission = await agoraService.requestPermissionForVideoCall();

      if (!permission) {
        throw "Unable to make video call because permissions were denied";
      }

      final call = await callRepository.makeVideoCall(
        receiverId: callRecipient.userId,
        callerId: currentUser!.id,
      );

      if (call.token == null) throw "Token is unavailable";

      await setupAgora(
        channelId: call.channelId,
        agoraUid: call.agoraUid,
        token: call.token!,
        callType: CallType.video,
      );
      emit(state.copyWith(call: call));
    } catch (e) {
      showErrorMessage(e.toString());
      emit(state.copyWith(callState: CallState.callFailed));
    }
  }

  Future<void> setupAgora({
    required String channelId,
    required String token,
    required int agoraUid,
    required CallType callType,
  }) async {
    await agoraService.initializeEngine();
    await agoraService.initializeLocalView(callType: callType);
    agoraService.setupEventHandlers(
      onJoinChannelSuccess: (connection, _) {
        localUserId = connection.localUid;
        if (localUserId != null && state.callType == CallType.video) {
          emit(
            state.copyWith(
              localVideoWidget: agoraService.getLocalUserVideo(
                userId: localUserId!,
              ),
            ),
          );
        }
      },
      onUserJoined: (connection, userId, _) {
        remoteUserId = userId;
        print("User joined: $userId");
        emit(
          state.copyWith(
            callState: CallState.connected,
            remoteVideoWidget: agoraService.getRemoteUserVideo(
              userId: userId,
              channel: channelName,
            ),
          ),
        );
      },
      onUserOffline:
          (connection, userId, UserOfflineReasonType userOfflineReasonType) {},
    );

    await agoraService.joinChannel(
      channelId: channelName,
      token: CallBloc.token,
      uid: 0,
      callType: callType,
    );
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
        return;
      }
      showErrorMessage(e.toString());
    }
  }

  Future<void> endCall() async {
    if (state.call == null) return;
    emit(state.copyWith(callState: CallState.callEnded));
    try {
      await callRepository.endCall(call: state.call!);
      await agoraService.leaveChannel();
    } catch (e) {
      showErrorMessage(e.toString());
    }
  }

  Future<void> declineCall({required CallEntity call}) async {
    if (state.call == null) return;
    try {
      await callRepository.declineCall(call: call);
    } catch (_) {
      // showErrorMessage(e.toString());
    }
  }

  Future<void> missCall({required CallEntity call}) async {
    if (state.call == null) return;
    try {
      await callRepository.missCall(call: call);
    } catch (_) {
      // showErrorMessage(e.toString());
    }
  }

  void resetState() {
    emit(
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
    );
  }

  @override
  Future<void> close() {
    acceptCallSub.cancel();
    return super.close();
  }
}
