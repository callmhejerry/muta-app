import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:permission_handler/permission_handler.dart';

class AgoraService {
  RtcEngine? engine;

  Future<void> initializeEngine() async {
    engine = createAgoraRtcEngine();
    await engine?.initialize(
      RtcEngineContext(
        appId: Constants.agoraAppId,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );
  }

  Future<void> initializeLocalView({required CallType callType}) async {
    if (callType == CallType.video) {
      await engine?.enableVideo();
      await engine?.startPreview();
    }
  }

  Widget? getLocalUserVideo({required int userId}) {
    if (engine == null) return null;
    return AgoraVideoView(
      controller: VideoViewController(
        rtcEngine: engine!,
        canvas: VideoCanvas(
          uid: userId,
          renderMode: RenderModeType.renderModeHidden,
        ),
      ),
    );
  }

  Widget? getRemoteUserVideo({required int userId, required String? channel}) {
    if (engine == null) return null;
    return AgoraVideoView(
      controller: VideoViewController.remote(
        rtcEngine: engine!,
        canvas: VideoCanvas(uid: userId),
        connection: RtcConnection(channelId: channel), // Specifies the channel
      ),
    );
  }

  Future<bool> requestPermissionForVideoCall() async {
    final permission = await [
      Permission.microphone,
      Permission.camera,
    ].request();

    final microphonePermissionStatus = permission[Permission.microphone];
    final cameraPermissionStatus = permission[Permission.camera];

    if (microphonePermissionStatus == null || cameraPermissionStatus == null) {
      return false;
    }

    return microphonePermissionStatus.isGranted &&
        cameraPermissionStatus.isGranted;
  }

  Future<void> joinChannel({
    required String token,
    required String channelId,
    required CallType callType,
    required int uid,
  }) async {
    await engine?.joinChannel(
      token: token,
      channelId: channelId,
      uid: uid,
      options: ChannelMediaOptions(
        autoSubscribeVideo: true,
        autoSubscribeAudio: true,
        publishCustomAudioTrack: true,
        publishCameraTrack: true,
        publishMicrophoneTrack: true,
        channelProfile: ChannelProfileType.channelProfileCommunication,
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
      ),
    );
  }

  Future<void> leaveChannel() async {
    await engine?.leaveChannel();
    await engine?.release();
  }

  Future<void> muteAudio() async {
    engine?.muteLocalAudioStream(true);
  }

  Future<void> unmuteAudio() async {
    await engine?.muteLocalAudioStream(false);
  }

  Future<void> turnOnSpeaker() async {
    await engine?.setEnableSpeakerphone(true);
  }

  Future<void> turnOffSpeaker() async {
    await engine?.setEnableSpeakerphone(false);
  }

  void setupEventHandlers({
    void Function(RtcConnection, int)? onJoinChannelSuccess,
    void Function(RtcConnection, int, int)? onUserJoined,
    void Function(ErrorCodeType, String)? onError,
    void Function(RtcConnection, int, UserOfflineReasonType)? onUserOffline,
    void Function(
      RtcConnection,
      ConnectionStateType,
      ConnectionChangedReasonType,
    )?
    onConnectionStateChanged,
  }) {
    engine?.registerEventHandler(
      RtcEngineEventHandler(
        onConnectionStateChanged: onConnectionStateChanged,
        onError: onError,
        onJoinChannelSuccess: onJoinChannelSuccess,
        onUserJoined: onUserJoined,
        onUserOffline: onUserOffline,
      ),
    );
  }
}
