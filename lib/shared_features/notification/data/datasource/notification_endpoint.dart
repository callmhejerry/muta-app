abstract class NotificationEndpoint {
  static const getNotifications = '/users/get-notifications';
  static const markNotificationAsRead = '/users/mark-notification-as-read';
  static const markAllNotificationsAsRead =
      '/users/mark-all-notifications-as-read';
  static const deleteNotification = '/users/delete-notifications';
  static const deleteAllNotification = '/users/delete-all-notifications';
  static const unreadNotificationCount =
      "/users/get-unread-notifications-count";
}
