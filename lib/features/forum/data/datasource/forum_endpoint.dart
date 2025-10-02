abstract class ForumEndpoint {
  static const groupChatId = "general-group-forum";

  static const String getGroupChatMessages =
      '/chat/get-chat-messages/$groupChatId';
}
