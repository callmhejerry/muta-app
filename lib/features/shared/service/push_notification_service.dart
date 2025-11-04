import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:muta_app/core/observability/app_logger.dart';
import 'package:muta_app/features/calls/data/datasource/call_local_storage.dart';
import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/shared/service/notification_service.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessages(RemoteMessage message) async {
  await Firebase.initializeApp();
  handleBackgroundMessageForCalls(message);
}

void handleBackgroundMessageForCalls(RemoteMessage message) async {
  final payload = message.data;
  if (payload['notificationType'] == "call") {
    // get call from payload
    final call = CallResponseDto.fromJson(payload);

    // register data sources and repositories
    registerDataSources();
    registerRepositories();
    final ICallRepository callRepository = sl.get<ICallRepository>();

    callRepository.updateCallStatus(
      call: call.toCallEntity(),
      callStatus: CallStatus.ringing,
    );

    CallNotificationService.init();

    if (Platform.isAndroid) {
      await CallNotificationService.showIncomingCall(call: call.toCallEntity());
    }

    CallNotificationService.onCallDeclined.listen((call) {
      try {
        callRepository.updateCallStatus(
          call: call,
          callStatus: CallStatus.rejected,
        );
      } catch (e, s) {
        AppLogger.e("Update call status to declined failed", e, s, {
          "call": call.toJson(),
        });
      }
    });

    CallNotificationService.onCallAccepted.listen((_) async {
      try {
        await CallStorage.saveCall(call.toJson());
      } catch (e, s) {
        AppLogger.e("Failed to save call to local storage", e, s, {
          "call": call.toJson(),
        });
      }
    });

    CallNotificationService.onMissedCallStream.listen((call) {
      try {
        final ICallRepository callRepository = sl.get<ICallRepository>();
        callRepository.updateCallStatus(
          call: call,
          callStatus: CallStatus.missed,
        );
      } catch (e, s) {
        AppLogger.e("Update call status to declined missed", e, s, {
          "call": call.toJson(),
        });
      }
    });

    await Future.delayed(Duration(seconds: 30), () {});
  }
}

class PushNotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final UserRepository userRepository;

  PushNotificationService({required this.userRepository});

  Future<void> initialize() async {
    try {
      await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        handleForegroundMessages(message);
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});

      FirebaseMessaging.onBackgroundMessage(handleBackgroundMessages);
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        try {
          await userRepository.updateDeviceToken(deviceToken: newToken);
        } catch (_) {}
      });
      getDeviceToken();
    } catch (_) {}
  }

  Future<void> getInitialMessageWhenAppIsOpenedFromTerminatedState() async {
    try {
      RemoteMessage? initialMessage = await messaging.getInitialMessage();
      if (initialMessage != null) {}
    } catch (_) {}
  }

  Future<String?> getDeviceToken() async {
    try {
      String? token = await messaging.getToken();
      if (token != null) {
        await userRepository.updateDeviceToken(deviceToken: token);
      }
      debugPrint("[PushNotificationService] Device Token: $token");
      return token;
    } catch (e) {
      return null;
    }
  }

  Future<void> handleForegroundMessages(RemoteMessage message) async {
    if (kDebugMode) {
      print("[PushNotificationService] Foreground message received");
      print("[PushNotificationService] Message data: ${message.data}");
      print(
        "[PushNotificationService] Message notification: ${message.notification}, Message type: ${message.messageType}",
      );
    }

    try {
      if (message.data['notificationType'] == "call") {
        final call = CallResponseDto.fromJson(message.data);
        CallNotificationService.showIncomingCall(call: call.toCallEntity());
      }
      if (message.notification != null) {
        final title = message.notification!.title ?? '';
        final body = message.notification!.body ?? '';
        NotificationService.showNotification(title: title, body: body);
      }
    } catch (_) {}
  }
}
