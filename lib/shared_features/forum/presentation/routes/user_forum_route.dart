import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

import '../../../../user_app/route/user_app_route.dart';
import '../screens/forum_screen.dart';
import '../screens/forum_view_user_profile_screen.dart';

const userForumRoute = TypedGoRoute<ForumRoute>(
  path: '/user/forum',
  routes: [TypedGoRoute<ForumViewUserProfileRoute>(path: "view-user")],
);

class ForumRoute extends GoRouteData with $ForumRoute {
  const ForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ForumScreen();
}

class ForumViewUserProfileRoute extends GoRouteData
    with $ForumViewUserProfileRoute {
  final UserEntity $extra;
  // static final $parentNavigatorKey = userAppNavigatorKey;

  const ForumViewUserProfileRoute({required this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ForumViewUserProfileScreen(user: $extra, isCoach: false);
}
