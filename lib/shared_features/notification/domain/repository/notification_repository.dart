import 'package:muta_app/shared_features/notification/data/datasource/notification_datasource.dart';
import 'package:muta_app/shared_features/notification/domain/entities/notification_entity.dart';
import 'package:muta_app/shared_features/notification/domain/repository/i_notification_repository.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_datasource.dart';

class NotificationRepository implements INotificationRepository {
  final NotificationDatasource notificationDatasource;
  final UserDatasource userDatasource;

  NotificationRepository({
    required this.notificationDatasource,
    required this.userDatasource,
  });

  @override
  Future<void> deleteSelectedNotifications({
    required List<String> notiifcationIds,
  }) {
    return notificationDatasource.deleteMultipleNotifications(
      notificationIds: notiifcationIds,
    );
  }

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    final response = await notificationDatasource.getNotifications();
    return response.map((r) {
      return NotificationEntity(
        description: r.description,
        type: NotificationType.values.byName(r.type ?? "system"),
        isRead: r.isRead,
        createdAt: r.createdAt,
        id: r.id,
        title: r.title,
      );
    }).toList();
  }

  @override
  Future markNotificationsAsRead({required List<String> notificationIds}) {
    return notificationDatasource.markNotificationsAsRead(
      notificationIds: notificationIds,
    );
  }

  @override
  Future markAllNotificationsAsRead() async {
    await notificationDatasource.markAllNotificationAsRead();
  }

  @override
  Future deleteAllNotification() async {
    await notificationDatasource.deleteAllNotifications();
  }

  @override
  Future<int> getUnreadNotificationCount() async {
    return await notificationDatasource.getUnreadNotificationCount();
  }
}
