import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../coach_app/routes/coach_app_routes.dart';
import '../screens/chat_list_screen.dart';
import '../screens/chat_screen.dart';

const coachChatRoute = TypedGoRoute<CoachChatListRoute>(
  path: '/coach/chat',
  routes: [TypedGoRoute<CoachChatRoute>(path: ':chatId')],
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
