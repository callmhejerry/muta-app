import 'package:muta_app/features/notification/data/datasource/notification_datasource.dart';
import 'package:muta_app/features/notification/domain/entities/notification_entity.dart';
import 'package:muta_app/features/notification/domain/repository/i_notification_repository.dart';
import 'package:muta_app/features/user_profile/model/datasource/user_datasource.dart';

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
        isRead: true,
        time: r.time,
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
  Future sendDeviceId({required String deviceId}) async {
    await userDatasource.updateDeviceToken(deviceToken: deviceId);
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
