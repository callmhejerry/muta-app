import 'package:muta_app/features/notification/data/datasource/notification_datasource.dart';
import 'package:muta_app/features/notification/domain/entities/notification_entity.dart';
import 'package:muta_app/features/notification/domain/repository/i_notification_repository.dart';

class NotificationRepository implements INotificationRepository {
  final NotificationDatasource notificationDatasource;

  NotificationRepository({required this.notificationDatasource});

  @override
  Future deleteSelectedNotifications({required List<String> notiifcationIds}) {
    // TODO: implement deleteNotifications
    throw UnimplementedError();
  }

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    final response = await notificationDatasource.getNotifications();
    return response.map((r) {
      return NotificationEntity(
        description: r.description,
        isRead: true,
        time: r.time,
        id: r.id,
        title: r.title,
      );
    }).toList();
  }

  @override
  Future markNotificationsAsRead({required List<String> notificationIds}) {
    // TODO: implement markNotificationsAsRead
    throw UnimplementedError();
  }

  @override
  Future sendDeviceId({required String deviceId}) {
    // TODO: implement sendDeviceId
    throw UnimplementedError();
  }

  @override
  Future markAllNotificationsAsRead() {
    // TODO: implement markAllNotificationsAsRead
    throw UnimplementedError();
  }

  @override
  Future deleteAllNotification() {
    // TODO: implement deleteAllNotification
    throw UnimplementedError();
  }
}
