import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/shared_features/notification/data/datasource/notification_endpoint.dart';
import 'package:muta_app/shared_features/notification/data/dto/notification_response_dto.dart';

class NotificationDatasource {
  final AppClient appClient;
  NotificationDatasource({required this.appClient});

  Future<List<NotificationResponseDto>> getNotifications() async {
    final response = await appClient.get(
      path: NotificationEndpoint.getNotifications,
    );

    return NotificationResponseDto.toList(response['data']['message']);
  }

  Future<void> markNotificationsAsRead({
    required List<String> notificationIds,
  }) async {
    final data = {"notificationids": notificationIds};
    await appClient.post(
      path: NotificationEndpoint.markNotificationAsRead,
      data: data,
    );
  }

  Future<dynamic> markAllNotificationAsRead() async {
    final response = await appClient.post(
      path: NotificationEndpoint.markAllNotificationsAsRead,
    );
    return response;
  }

  Future<dynamic> deleteAllNotifications() async {
    final resposne = await appClient.delete(
      path: NotificationEndpoint.deleteAllNotification,
    );

    return resposne;
  }

  Future<void> deleteMultipleNotifications({
    required List<String> notificationIds,
  }) async {
    final data = {"notificationids": notificationIds};
    await appClient.delete(
      path: NotificationEndpoint.deleteNotification,
      data: data,
    );
  }

  Future<int> getUnreadNotificationCount() async {
    final response = await appClient.get(
      path: NotificationEndpoint.unreadNotificationCount,
    );

    return response['data']['message'];
  }
}
