import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessages(RemoteMessage message) async {
  await Firebase.initializeApp();
}

class PushNotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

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
      return token;
    } catch (e) {
      return null;
    }
  }

  Future<void> handleForegroundMessages(RemoteMessage message) async {}
}
