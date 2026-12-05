abstract class ForumEndpoint {
  static const groupChatId = "general-group-forum";

  static String getGroupChatMessages(String id) =>
      '/chat/get-chat-messages/$id';

  static String getGroupInfo = '/chat/general-chat';
  static String sendMessage = '/chat/send-message';
  static const searchMessage = '/chat/search-message';
  static String likeUnlike(String messageId) =>
      '/chat/like-unlike-message/$messageId';
  static String getUnreadMessages = '/chat/get-unread-messages';
  static String deleteMessage(String messageId) =>
      '/chat/delete-message/$messageId';
}
