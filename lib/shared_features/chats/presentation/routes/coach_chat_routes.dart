import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screens/chat_list_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/view_user_profile_screen.dart';

const coachChatRoute = TypedGoRoute<CoachChatListRoute>(
  path: '/coach/chat',
  routes: [
    TypedGoRoute<CoachChatRoute>(
      path: ':chatId',
      routes: [
        TypedGoRoute<ViewUserScreenRoute>(path: 'view-user', routes: []),
      ],
    ),
  ],
);

class CoachChatRoute extends GoRouteData with $CoachChatRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;

  const CoachChatRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

class CoachChatListRoute extends GoRouteData with $CoachChatListRoute {
  const CoachChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

class ViewUserScreenRoute extends GoRouteData with $ViewUserScreenRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;

  const ViewUserScreenRoute({required this.$extra, required this.chatId});
  final UserEntity $extra;
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ViewUserProfileScreen(user: $extra, chatId: chatId);
}
