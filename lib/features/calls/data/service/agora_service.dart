import 'dart:math';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/calls/bloc/call_bloc_state.dart';
import 'package:permission_handler/permission_handler.dart';

class AgoraService {
  late RtcEngine engine;

  Future<void> initializeEngine() async {
    engine = createAgoraRtcEngine();
    await engine.initialize(
      RtcEngineContext(
        appId: Constants.agoraAppId,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );
  }

  Future<void> initializeLocalView({required CallType callType}) async {
    if (callType == CallType.video) {
      await engine.enableVideo();
      await engine.startPreview();
    }
    await engine.enableAudio();
    await engine.enableLocalAudio(true);

    // await engine.setEnableSpeakerphone(false);
    // await engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
  }

  Widget getLocalUserVideo({required int userId}) {
    return AgoraVideoView(
      controller: VideoViewController(
        rtcEngine: engine,
        canvas: VideoCanvas(
          uid: userId,
          renderMode: RenderModeType.renderModeHidden,
        ),
      ),
    );
  }

  Widget getRemoteUserVideo({required int userId, required String? channel}) {
    return AgoraVideoView(
      controller: VideoViewController.remote(
        rtcEngine: engine,
        canvas: VideoCanvas(uid: userId),
        connection: RtcConnection(channelId: channel), // Specifies the channel
      ),
    );
  }

  Future<bool> requestPermissionForVideoCall() async {
    final permission =
        await [Permission.microphone, Permission.camera].request();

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
    print("[Agora] joining call with channel id $channelId with token $token");
    // 50a1d194-9667-4458-abf6-97831e031487
    // 50a1d194-9667-4458-abf6-97831e031487
    //

    await engine.joinChannel(
      token: token,
      channelId: channelId,
      uid: uid,
      options: ChannelMediaOptions(
        autoSubscribeVideo: true,
        autoSubscribeAudio: true,
        publishCustomAudioTrack: true,
        publishCameraTrack: true,
        publishMicrophoneTrack: true,
        // channelProfile: ChannelProfileType.channelProfileCommunication,
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
      ),
    );
  }

  Future<void> leaveChannel() async {
    await engine.leaveChannel();
    await engine.release();
  }

  Future<void> muteAudio() async {
    engine.muteLocalAudioStream(true);
  }

  Future<void> unmuteAudio() async {
    await engine.muteLocalAudioStream(false);
  }

  Future<void> turnOnSpeaker() async {
    await engine.setEnableSpeakerphone(true);
  }

  Future<void> turnOffSpeaker() async {
    await engine.setEnableSpeakerphone(false);
  }

  void setupEventHandlers({
    void Function(RtcConnection, int)? onJoinChannelSuccess,
    void Function(RtcConnection, int, int)? onUserJoined,
    void Function(RtcConnection, int, UserOfflineReasonType)? onUserOffline,
  }) {
    engine.registerEventHandler(
      RtcEngineEventHandler(
        onError: (err, msg) {
          print("[Agora] Error: $err, message: $msg");
          showErrorMessage(msg, title: err.name);
        },
        onJoinChannelSuccess: (connection, elapsed) {
          debugPrint("[Agora] Local user ${connection.localUid} joined");
          if (onJoinChannelSuccess != null) {
            onJoinChannelSuccess(connection, elapsed);
          }
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          debugPrint("[Agora] Remote user $remoteUid joined");
          if (onUserJoined != null) {
            onUserJoined(connection, remoteUid, elapsed);
          }
        },
        onUserOffline: (
          RtcConnection connection,
          int remoteUid,
          UserOfflineReasonType reason,
        ) {
          debugPrint("[Agora] Remote user $remoteUid left");
          if (onUserOffline != null) {
            onUserOffline(connection, remoteUid, reason);
          }
        },
      ),
    );
  }
}
