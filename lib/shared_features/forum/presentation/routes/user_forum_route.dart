import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../user_app/route/user_app_route.dart';
import '../screens/forum_screen.dart';

const userForumRoute = TypedGoRoute<ForumRoute>(path: '/user/forum');

class ForumRoute extends GoRouteData with $ForumRoute {
  const ForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ForumScreen();
}
