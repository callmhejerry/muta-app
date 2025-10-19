import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessages(RemoteMessage message) async {
  await Firebase.initializeApp();
  handleBackgroundMessageForCalls(message);
}

void handleBackgroundMessageForCalls(RemoteMessage message) async {
  final payload = message.data;
  if (payload['notificationType'] == "Call") {
    // get call from payload
    final call = CallEntity.fromJson(payload['call']);

    // register data sources and repositories
    registerDataSources();
    registerRepositories();

    CallNotificationService.init();
    CallNotificationService.onCallDeclined.listen((call) {
      try {
        final ICallRepository callRepository = sl.get<ICallRepository>();
        callRepository.endCall(call: call);
      } catch (_) {
        // TODO: log in remote logger
      }
    });

    CallNotificationService.onCallAccepted.listen((call) async {
      try {
        final sharedPref = await SharedPreferences.getInstance();
        await sharedPref.setString(
          Constants.acceptedCallKey,
          jsonEncode(call.toJson()),
        );
      } catch (_) {
        // TODO: log in remote logger
      }
    });

    CallNotificationService.onMissedCallStream.listen((call) {
      try {
        final ICallRepository callRepository = sl.get<ICallRepository>();
        callRepository.missCall(call: call);
      } catch (_) {
        //TODO log in remote logger
      }
    });

    if (Platform.isAndroid) {
      await CallNotificationService.showIncomingCall(call: call);
    }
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
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
        userRepository.updateDeviceToken(deviceToken: newToken);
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
      print(token);
      return token;
    } catch (e) {
      return null;
    }
  }

  Future<void> handleForegroundMessages(RemoteMessage message) async {}
}
