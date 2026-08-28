import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/core/utils/app_logger.dart';
import 'package:muta_app/shared_features/calls/data/datasource/call_local_storage.dart';
import 'package:muta_app/shared_features/calls/data/models/call_response_dto.dart';
import 'package:muta_app/shared_features/calls/data/models/scheduled_call_dto.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/shared_features/chats/data/models/chat_message_response_dto.dart';
import 'package:muta_app/shared_features/forum/data/models/forum_message_model.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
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
      channelId: call.toCallEntity().channelId,
      callStatus: CallStatus.ringing,
    );

    CallNotificationService.init();

    if (Platform.isAndroid) {
      await CallNotificationService.showIncomingCall(call: call.toCallEntity());
    }

    CallNotificationService.onCallDeclined.listen((call) {
      try {
        callRepository.updateCallStatus(
          channelId: call.channelId,
          callStatus: CallStatus.rejected,
        );
      } catch (e, s) {
        AppLogger.e("Update call status to declined failed", e, s);
      }
    });

    CallNotificationService.onCallAccepted.listen((_) async {
      try {
        await CallStorage.saveCall(call.toJson());
      } catch (e, s) {
        AppLogger.e("Failed to save call to local storage", e, s);
      }
    });

    CallNotificationService.onMissedCallStream.listen((channelId) {
      try {
        final ICallRepository callRepository = sl.get<ICallRepository>();
        callRepository.updateCallStatus(
          channelId: channelId,
          callStatus: CallStatus.missed,
        );
      } catch (e, s) {
        AppLogger.e("Update call status to declined missed", e, s);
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
  final IUserRepository userRepository;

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
    try {
      if (message.data.isNotEmpty) {
        AppLogger.d(message.data);
        final notification = jsonDecode(message.data['notification']);
        final notificationType = NotificationType.values.byName(
          message.data['notificationType'],
        );

        AppLogger.d({
          'message': "Foreground message received",
          'data': message.data,
          'notification': notification,
        });

        switch (notificationType) {
          case NotificationType.call:
            final call = CallResponseDto.fromJson(notification);
            CallNotificationService.showIncomingCall(call: call.toCallEntity());
            break;
          case NotificationType.general:
            final title = message.data['notification']['title'] ?? "";
            final body = message.data['notification']['body'] ?? "";
            NotificationService.showNotification(
              title: title,
              body: body,
              payload: jsonEncode(message.data),
            );
            break;
          case NotificationType.chat:
            final chatMessage = ChatMessageResponseDto.fromJson(
              notification['message'],
            );
            final senderName = notification['senderName'];
            // final senderImage = message.data['senderImage'];
            NotificationService.showNotification(
              title: senderName,
              body: chatMessage.message,
              payload: jsonEncode(message.data),
            );
            break;
          case NotificationType.forum:
            final forumMessage = ForumMessageModel.fromJson(
              notification['message'],
            );
            final senderName = notification['senderName'];
            NotificationService.showNotification(
              title: "Forum",
              body: "$senderName: ${forumMessage.message}",
              payload: jsonEncode(message.data),
            );
            break;
          case .scheduledCall:
            final scheduledCall = ScheduledCallDto.fromJson(notification);
            await NotificationService.scheduleNotification(
              id: scheduledCall.hashCode,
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
      }

      if (message.notification != null && message.data.isEmpty) {
        final title = message.notification!.title ?? '';
        final body = message.notification!.body ?? '';
        NotificationService.showNotification(title: title, body: body);
      }
    } catch (e, s) {
      AppLogger.e("Failed to show foreground notification", e, s);
    }
  }
}
