import 'package:muta_app/coach_app/routes/coach_app_routes.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'dart:async';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart'
    show CallBlocState, CallState, CallType;
import 'package:muta_app/shared_features/calls/data/service/agora_service.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_update.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_user_entity.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/route/user_app_route.dart';

import '../../presentation/routes/coach_call_route.dart';
import '../../presentation/routes/user_call_route.dart';

class CallBloc extends Cubit<CallBlocState> {
  final AgoraService agoraService;
  final ICallRepository callRepository;

  late StreamSubscription callAcceptSubscription;
  late StreamSubscription callMissedSubcription;
  late StreamSubscription callDeclinedSubscription;
  late StreamSubscription callIncomingSubcription;

  late StreamSubscription<CallUpdate> callUpdateSubscription;

  CallBloc({required this.agoraService, required this.callRepository})
    : super(
        CallBlocState(
          remoteVideoWidget: null,
          callRecipient: null,
          callState: CallState.unknown,
          isMuted: false,
          isSpeakerOn: false,
          localVideoWidget: null,
          callType: null,
          call: null,
        ),
      ) {
    callAcceptSubscription = CallNotificationService.onCallAccepted.listen((
      call,
    ) {
      joinCall(call: call);
    });
    callMissedSubcription = CallNotificationService.onMissedCallStream.listen(
      missCall,
    );
    callDeclinedSubscription = CallNotificationService.onCallDeclined.listen(
      declineCall,
    );
    callIncomingSubcription = CallNotificationService.incomingCallStream.listen(
      ringCall,
    );
    callUpdateSubscription = callRepository.onCallUpdate.listen(onCallUpdate);
  }

  Future<void> onCallUpdate(CallUpdate callUpdate) async {
    if (state.call == null) return;
    if (state.call!.callId != callUpdate.callId) return;

    switch (callUpdate.callStatus) {
      case CallStatus.ringing:
        emit(state.copyWith(callState: CallState.ringing));
        break;
      case CallStatus.missed:
        emit(state.copyWith(callState: CallState.missed));
        await agoraService.leaveChannel();
      case CallStatus.rejected:
        await agoraService.leaveChannel();
        emit(state.copyWith(callState: CallState.declined));
      default:
    }
  }

  Future<void> missCall(String channelId) async {
    try {
      await callRepository.updateCallStatus(
        channelId: channelId,
        callStatus: CallStatus.missed,
      );
    } catch (_) {}
  }

  Future<void> ringCall(CallEntity call) async {
    try {
      await callRepository.updateCallStatus(
        channelId: call.channelId,
        callStatus: CallStatus.ringing,
      );
    } catch (_) {}
  }

  Future<void> declineCall(CallEntity call) async {
    try {
      await callRepository.updateCallStatus(
        channelId: call.channelId,
        callStatus: CallStatus.rejected,
      );
    } catch (_) {}
  }

  Future<bool> checkPermission() async {
    final permission = await agoraService.requestPermissionForVideoCall();
    if (!permission) {
      showInfoMessage(
        "Please allow permission in permission setting before you can proceed to call",
        title: "Permission Denied",
      );
    }
    return permission;
  }

  Future<void> joinCall({required CallEntity call}) async {
    if (state.call != null && state.call?.callId != call.callId) {
      agoraService.leaveChannel();
      resetState();
    }

    if (state.callState == CallState.joining) return;

    try {
      emit(
        state.copyWith(
          call: call,
          callRecipient: call.callInitiator,
          callType: call.callType,
          callState: CallState.joining,
        ),
      );

      if (call.callType == CallType.audio) {
        (AppConfig.userType == UserType.user
            ? const UserVoiceCallRoute().push(
                userAppNavigatorKey.currentContext!,
              )
            : const CoachVoiceCallRoute().push(
                coachAppNavigatorKey.currentContext!,
              ));
      } else {
        (AppConfig.userType == UserType.user
            ? const UserVideoCallRoute().push(
                userAppNavigatorKey.currentContext!,
              )
            : const CoachVideoCallRoute().push(
                coachAppNavigatorKey.currentContext!,
              ));
      }

      if (!await checkPermission()) return;

      final currentUser = sl.get<IUserRepository>().user;
      if (currentUser == null) throw "Could not find current user";

      await setUpAgora(call: call);
    } catch (e, stackTrace) {
      await agoraService.leaveChannel();
      emit(state.copyWith(callState: CallState.callFailed));
      showErrorMessage(
        e.toString(),
        title: "Call Failed",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> makeVoiceCall({required CallUserEntity callRecipient}) async {
    if (state.callState == CallState.calling) return;
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.audio,
        ),
      );
      if (!await checkPermission()) return;

      final currentUser = sl.get<IUserRepository>().user;
      if (currentUser == null) throw "Could not find current user";

      final call = await callRepository.makeVoiceCall(
        receiverId: callRecipient.userId,
        callerId: currentUser.id,
      );

      emit(state.copyWith(call: call));

      await setUpAgora(call: call);
    } catch (e, stackTrace) {
      await agoraService.leaveChannel();
      emit(state.copyWith(callState: CallState.callFailed));
      if (e is AgoraRtcException) {
        showErrorMessage(
          e.message ?? "",
          title: "Call Failed",
          error: e,
          stackTrace: stackTrace,
        );
      }
      showErrorMessage(
        e.toString(),
        title: "Call Failed",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> makeVideoCall({required CallUserEntity callRecipient}) async {
    if (state.callState == CallState.calling) return;
    try {
      emit(
        state.copyWith(
          callRecipient: callRecipient,
          callState: CallState.calling,
          callType: CallType.video,
        ),
      );
      if (!await checkPermission()) return;

      final currentUser = sl.get<IUserRepository>().user;
      if (currentUser == null) throw "Could not find current user";

      final call = await callRepository.makeVideoCall(
        receiverId: callRecipient.userId,
        callerId: currentUser.id,
      );

      emit(state.copyWith(call: call));

      await setUpAgora(call: call);
    } catch (e, stackTrace) {
      await agoraService.leaveChannel();
      emit(state.copyWith(callState: CallState.callFailed));
      showErrorMessage(
        e.toString(),
        title: "Call Failed",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future setUpAgora({required CallEntity call}) async {
    String? agoraToken = call.token;
    int? agoraUid = call.agoraUid;
    if (agoraToken == null || agoraUid == null) {
      final response = await callRepository.getAgoraToken(callId: call.callId);
      agoraToken = response.token;
      agoraUid = response.agoraUid;
    }

    await agoraService.initializeEngine();
    await agoraService.initializeLocalView(callType: call.callType);
    agoraService.setupEventHandlers(
      onConnectionStateChanged:
          (connection, connectionStateType, connectionReason) async {
            switch (connectionStateType) {
              case ConnectionStateType.connectionStateReconnecting:
                emit(state.copyWith(callState: CallState.reconnecting));
                break;
              case ConnectionStateType.connectionStateFailed:
                await agoraService.leaveChannel();
                emit(state.copyWith(callState: CallState.callFailed));
                showErrorMessage(
                  "Failed to establish connection",
                  title: "Call Failed",
                  error: '',
                  stackTrace: null,
                );
                break;
              default:
            }
          },
      onError: (ErrorCodeType errorCodeType, error) {
        showErrorMessage(
          error,
          title: "Error code${errorCodeType.value()}",
          error: error,
          stackTrace: null,
        );
      },
      onJoinChannelSuccess: (connection, timeElasped) {
        emit(
          state.copyWith(
            localVideoWidget: state.callType == CallType.video
                ? agoraService.getLocalUserVideo(userId: agoraUid!)
                : null,
          ),
        );
        Timer(Duration(seconds: 45), () async {
          if (state.callState == CallState.calling ||
              state.callState == CallState.ringing) {
            await agoraService.leaveChannel();
            await callRepository.updateCallStatus(
              channelId: call.channelId,
              callStatus: CallStatus.ended,
            );
            emit(state.copyWith(callState: CallState.unknown));
          }
        });
      },
      onUserJoined: (connection, userId, timeElasped) {
        emit(
          state.copyWith(
            remoteVideoWidget: state.callType == CallType.video
                ? agoraService.getRemoteUserVideo(
                    userId: userId,
                    channel: call.channelId,
                  )
                : null,
            callState: CallState.connected,
          ),
        );
      },
      onUserOffline:
          (connection, userId, UserOfflineReasonType offlineReason) async {
            late String reason;
            final String remoteUserName =
                state.callRecipient?.userName ?? "user";

            switch (offlineReason) {
              case UserOfflineReasonType.userOfflineQuit:
                reason = "$remoteUserName ended the call";
              case UserOfflineReasonType.userOfflineDropped:
                reason = "$remoteUserName switched went offline";
              case UserOfflineReasonType.userOfflineBecomeAudience:
                reason = "$remoteUserName went offline";
            }
            await agoraService.leaveChannel();
            emit(state.copyWith(callState: CallState.callEnded));
            showInfoMessage(reason, title: "Call Ended");
          },
    );

    await agoraService.joinChannel(
      token: agoraToken,
      channelId: call.channelId,
      callType: call.callType,
      uid: agoraUid,
    );
  }

  Future toggleSpeaker() async {
    final speakerState = state.isSpeakerOn;
    try {
      if (state.callState == CallState.connected) {
        emit(state.copyWith(isSpeakerOn: !speakerState));
        if (speakerState) {
          await agoraService.turnOffSpeaker();
        } else {
          agoraService.turnOnSpeaker();
        }
      }
    } catch (e, stackTrace) {
      showErrorMessage(
        "Failed to turn ${speakerState ? "off" : "on"} speaker",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(isSpeakerOn: speakerState));
    }
  }

  Future<void> toggleMute() async {
    final mic = state.isMuted;
    try {
      if (state.callState == CallState.connected) {
        emit(state.copyWith(isMuted: !mic));
        if (mic) {
          await agoraService.unmuteAudio();
        } else {
          agoraService.muteAudio();
        }
      }
    } catch (e, stackTrace) {
      showErrorMessage(
        "Failed to turn ${mic ? "unmute" : "mute"} mic",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(isMuted: mic));
    }
  }

  void resetState() {
    emit(
      CallBlocState(
        call: null,
        remoteVideoWidget: null,
        callRecipient: null,
        callState: CallState.unknown,
        isMuted: false,
        isSpeakerOn: false,
        localVideoWidget: null,
        callType: null,
      ),
    );
  }

  Future<void> endCall() async {
    try {
      await agoraService.leaveChannel();
      if (state.call != null) {
        await callRepository.updateCallStatus(
          channelId: state.call!.channelId,
          callStatus: CallStatus.ended,
        );
      }
    } catch (_) {
    } finally {
      emit(state.copyWith(callState: CallState.callEnded));
    }
  }

  @override
  Future<void> close() {
    callAcceptSubscription.cancel();
    callDeclinedSubscription.cancel();
    callMissedSubcription.cancel();
    return super.close();
  }
}
