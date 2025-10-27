abstract class ChatEndpoint {
  static const getChats = '/chat/get-chats';
  static const createChat = '/chat/create-private-chat';
  static String getChatMessages(String roomId) =>
      '/chat/get-chat-messages/$roomId';
  static String sendMessage = '/chat/send-message';
  static String getUnreadMessages = '/chat/get-unread-messages';
  // static const searchMessage = '/chat/search-message';
}
