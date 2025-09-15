import 'package:muta_app/features/notification/domain/entities/notification_entity.dart';

abstract interface class INotificationRepository {
  Future<List<NotificationEntity>> getNotifications();
  Future<dynamic> deleteSelectedNotifications({
    required List<String> notiifcationIds,
  });
  Future<dynamic> deleteAllNotification();
  Future<dynamic> markNotificationsAsRead({
    required List<String> notificationIds,
  });
  Future<dynamic> sendDeviceId({required String deviceId});
  Future<dynamic> markAllNotificationsAsRead();
}
