import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screen/notification_screen.dart';

const coachNotificationRoute = TypedGoRoute<CoachNotificationRoute>(
  path: '/coach/notification',
);

class CoachNotificationRoute extends GoRouteData with $CoachNotificationRoute {
  const CoachNotificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}
