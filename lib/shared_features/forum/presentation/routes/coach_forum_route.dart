import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screens/forum_screen.dart';
import '../screens/forum_view_user_profile_screen.dart';

const coachForumRoute = TypedGoRoute<CoachForumRoute>(
  path: '/coach/forum',
  routes: [TypedGoRoute<CoachForumViewUserProfileRoute>(path: 'view-user')],
);

class CoachForumRoute extends GoRouteData with $CoachForumRoute {
  const CoachForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ForumScreen();
}

class CoachForumViewUserProfileRoute extends GoRouteData
    with $CoachForumViewUserProfileRoute {
  final UserEntity $extra;
  static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachForumViewUserProfileRoute({required this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ForumViewUserProfileScreen(user: $extra, isCoach: true);
}
