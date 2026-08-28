import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../user_app/route/user_app_route.dart';
import '../screen/notification_screen.dart';

const userNotificationRoute = TypedGoRoute<UserNotificationRoute>(
  path: '/user/notification',
);

class UserNotificationRoute extends GoRouteData with $UserNotificationRoute {
  const UserNotificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}
