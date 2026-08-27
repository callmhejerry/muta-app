with open('lib/router/coach_shell_route.dart', 'r') as f:
    content = f.read()

chat_list_class = """
class CoachChatListRoute extends GoRouteData with $CoachChatListRoute {
  const CoachChatListRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}
"""

content += "\n" + chat_list_class

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(content)
