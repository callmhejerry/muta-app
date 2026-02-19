import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/core/observability/app_logger.dart';
import 'package:muta_app/features/calls/data/datasource/call_local_storage.dart';
import 'package:muta_app/features/calls/data/dto/call_response_dto.dart';
import 'package:muta_app/features/calls/data/dto/scheduled_call_dto.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/calls/domain/entity/call_entity.dart';
import 'package:muta_app/features/calls/domain/repo/i_call_repository.dart';
import 'package:muta_app/features/chats/data/models/chat_message_response_dto.dart';
import 'package:muta_app/features/forum/data/models/forum_message_model.dart';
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
  } else {
    if (message.notification != null) {
      final title = message.notification!.title ?? '';
      final body = message.notification!.body ?? '';
      NotificationService.showNotification(title: title, body: body);

      if (payload['notificationType'] == 'scheduledCall') {
        try {
          final scheduledCall = ScheduledCallDto.fromJson(payload);
          await NotificationService.scheduleNotification(
            id: DateTime.now().millisecondsSinceEpoch % 1000,
            payload: jsonEncode(payload),
            date: scheduledCall.scheduledDateTime.subtract(
              Duration(minutes: 5),
            ),
            title: '📞 Upcoming Call in 5 Minutes',
            body:
                'Your scheduled call begins in 5 minutes at ${scheduledCall.startTime}. Tap to join.',
            androidNotificationChannelId:
                Constants.scheduleCallNotificationChannelId,
            androidNotificationChannelDescription:
                Constants.scheduleCallNotificationChannelDescription,
          );
        } catch (_) {}
      }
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
      final notificationType = NotificationType.values.byName(
        message.data['notificationType'],
      );

      switch (notificationType) {
        case NotificationType.call:
          final call = CallResponseDto.fromJson(message.data);
          CallNotificationService.showIncomingCall(call: call.toCallEntity());
          break;
        case NotificationType.general:
          final title = message.data['title'] ?? "";
          final body = message.data['body'] ?? "";
          NotificationService.showNotification(
            title: title,
            body: body,
            payload: jsonEncode(message.data),
          );
          break;
        case NotificationType.chat:
          final chatMessage = ChatMessageResponseDto.fromJson(
            message.data['message'],
          );
          final senderName = message.data['senderName'];
          // final senderImage = message.data['senderImage'];
          NotificationService.showNotification(
            title: senderName,
            body: chatMessage.message,
            payload: jsonEncode(message.data),
          );
          break;
        case NotificationType.forum:
          final forumMessage = ForumMessageModel.fromJson(
            message.data['message'],
          );
          final senderName = message.data['senderName'];
          NotificationService.showNotification(
            title: "Forum",
            body: "$senderName: ${forumMessage.message}",
            payload: jsonEncode(message.data),
          );
          break;
        case .scheduledCall:
          final scheduledCall = ScheduledCallDto.fromJson(message.data);
          await NotificationService.scheduleNotification(
            id: DateTime.now().millisecondsSinceEpoch % 1000,
            payload: jsonEncode(message.data),
            date: scheduledCall.scheduledDateTime.subtract(
              Duration(minutes: 5),
            ),
            title: '📞 Upcoming Call in 5 Minutes',
            body:
                'Your scheduled call begins in 5 minutes at ${scheduledCall.startTime}. Tap to join.',
            androidNotificationChannelId:
                Constants.scheduleCallNotificationChannelId,
            androidNotificationChannelDescription:
                Constants.scheduleCallNotificationChannelDescription,
          );
        default:
      }

      if (message.notification != null) {
        final title = message.notification!.title ?? '';
        final body = message.notification!.body ?? '';
        NotificationService.showNotification(title: title, body: body);
      }
    } catch (_) {}
  }
}
