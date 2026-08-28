import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screens/forum_screen.dart';

const coachForumRoute = TypedGoRoute<CoachForumRoute>(path: "/coach/forum");

class CoachForumRoute extends GoRouteData with $CoachForumRoute {
  const CoachForumRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ForumScreen();
}
