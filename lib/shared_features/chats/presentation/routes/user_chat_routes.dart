import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/shared_features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/shared_features/chats/presentation/screens/chat_screen.dart';

import '../../../../user_app/route/user_app_route.dart';

const userChatRoute = TypedGoRoute<UserChatListRoute>(
  path: '/user/chat-list',
  routes: [TypedGoRoute<UserChatRoute>(path: ':chatId', routes: [])],
);

class UserChatListRoute extends GoRouteData with $UserChatListRoute {
  const UserChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

class UserChatRoute extends GoRouteData with $UserChatRoute {
  const UserChatRoute({required this.chatId});
  final String chatId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}
