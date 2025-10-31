import 'dart:async';

import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/calls/data/datasource/call_local_storage.dart';
import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';

class CallNotificationService {
  static String? currentCallUUID;

  static late StreamSubscription? callkitEventSubscription;

  static void init() {
    callkitEventSubscription = listenToEvent();
    getDevicePushVoipToken();
  }

  static final StreamController<CallEntity> _incomingCallStreamController =
      StreamController.broadcast();

  static final StreamController<CallEntity> _acceptedCallStreamController =
      StreamController.broadcast();

  static final StreamController<CallEntity> _declineCallStreamController =
      StreamController.broadcast();

  static final StreamController<CallEntity> _endCallStreamController =
      StreamController.broadcast();

  static final StreamController<CallEntity> _missedCallStreamController =
      StreamController.broadcast();

  static Stream<CallEntity> incomingCallStream =
      _incomingCallStreamController.stream;
  static Stream<CallEntity> onCallAccepted =
      _acceptedCallStreamController.stream;
  static Stream<CallEntity> onCallDeclined =
      _declineCallStreamController.stream;
  static Stream<CallEntity> onMissedCallStream =
      _missedCallStreamController.stream;
  static Stream<CallEntity> onCallEndStream = _endCallStreamController.stream;

  static int convertCallTypeToIntforCallNotification(CallType callType) {
    return switch (callType) {
      CallType.video => 1,
      CallType.audio => 0,
      CallType.unknown => 0,
    };
  }

  static Future<void> handleCallOpenApp() async {
    final callJson = await CallStorage.getSavedCall();

    if (callJson == null) return;

    // you can see if this is the best place to put this
    await CallStorage.clear();
    final callData = CallResponseDto.fromJson(callJson);
    _acceptedCallStreamController.add(callData.toCallEntity());
  }

  static Future<void> showIncomingCall({required CallEntity call}) async {
    currentCallUUID = call.callId;
    CallKitParams callKitParams = CallKitParams(
      id: currentCallUUID,
      nameCaller: call.callInitiator.userName,
      appName: 'Muta Fit',
      avatar: call.callInitiator.imageUrl,
      handle: call.callInitiator.userName,
      type: convertCallTypeToIntforCallNotification(call.callType),
      textAccept: 'Accept',
      textDecline: 'Decline',
      missedCallNotification: NotificationParams(
        showNotification: false,
        isShowCallback: false,
        subtitle: 'Missed call',
        callbackText: 'Call back',
      ),
      callingNotification: const NotificationParams(
        showNotification: false,
        isShowCallback: false,
        subtitle: 'Calling...',
        callbackText: 'Hang Up',
      ),
      duration: 30000,
      extra: call.toJson(),
      android: AndroidParams(
        isShowLogo: false,
        logoUrl: call.callInitiator.imageUrl,
        ringtonePath: 'system_ringtone_default',
        backgroundColor: '#0955fa',
        backgroundUrl: call.callInitiator.imageUrl,
        actionColor: '#4CAF50',
        textColor: '#ffffff',
        incomingCallNotificationChannelName: "Incoming Call",
        missedCallNotificationChannelName: "Missed Call",
        isShowCallID: false,
      ),
      ios: IOSParams(
        iconName: 'CallKitLogo',
        handleType: 'generic',
        supportsVideo: true,
        maximumCallGroups: 2,
        maximumCallsPerCallGroup: 1,
        audioSessionMode: 'default',
        audioSessionActive: true,
        audioSessionPreferredSampleRate: 44100.0,
        audioSessionPreferredIOBufferDuration: 0.005,
        supportsDTMF: true,
        supportsHolding: true,
        supportsGrouping: false,
        supportsUngrouping: false,
        ringtonePath: 'system_ringtone_default',
      ),
    );
    await FlutterCallkitIncoming.showCallkitIncoming(callKitParams);
  }

  static Future<void> showMissedCallNotification({
    required CallEntity call,
  }) async {
    CallKitParams params = CallKitParams(
      id: call.callId,
      nameCaller: call.callInitiator.userName,
      handle: call.callInitiator.userName,
      type: convertCallTypeToIntforCallNotification(call.callType),
      missedCallNotification: const NotificationParams(
        showNotification: true,
        isShowCallback: false,
        subtitle: 'Missed call',
        callbackText: 'Call back',
      ),
      android: const AndroidParams(
        isCustomNotification: true,
        isShowCallID: true,
      ),
      extra: call.toJson(),
    );
    return FlutterCallkitIncoming.showMissCallNotification(params);
  }

  static Future<void> endCall({required String callId}) async {
    await FlutterCallkitIncoming.endCall(callId);
  }

  static Future<void> setCallConnected({required String callId}) async {
    await FlutterCallkitIncoming.setCallConnected(callId);
  }

  static Future<String?> getDevicePushVoipToken() async {
    try {
      final pushToken = await FlutterCallkitIncoming.getDevicePushTokenVoIP();
      await handleVoipPushToken(string: pushToken);
      return pushToken;
    } catch (_) {}
    return null;
  }

  static handleVoipPushToken({required String? string}) {
    // TODO: IMPLEMENT SENDING THE PUSH TOKEN TO BACKEND
  }

  static CallEntity getCallFromEvent(CallEvent callEvent) {
    final body = Map<String, dynamic>.from(callEvent.body['extra']);
    final call = CallEntity.fromJson(body);
    return call;
  }

  static StreamSubscription<CallEvent?> listenToEvent() {
    return FlutterCallkitIncoming.onEvent.listen((event) {
      switch (event!.event) {
        case Event.actionCallIncoming:
          _incomingCallStreamController.add(getCallFromEvent(event));
          break;
        case Event.actionCallAccept:
          _acceptedCallStreamController.add(getCallFromEvent(event));
          break;
        case Event.actionCallDecline:
          _declineCallStreamController.add(getCallFromEvent(event));
          break;
        case Event.actionCallEnded:
          _endCallStreamController.add(getCallFromEvent(event));
          break;
        case Event.actionCallTimeout:
          _missedCallStreamController.add(getCallFromEvent(event));
          break;
        case Event.actionCallStart:
        case Event.actionCallCallback:
        case Event.actionCallToggleHold:
        case Event.actionCallToggleMute:
        case Event.actionCallToggleDmtf:
        case Event.actionCallToggleGroup:
        case Event.actionCallToggleAudioSession:
        case Event.actionCallCustom:
        case Event.actionCallConnected:
          break;
        case Event.actionDidUpdateDevicePushTokenVoip:
          getDevicePushVoipToken();
          break;
      }
    });
  }
}
