abstract class ChatEndpoint {
  static const createChat = '/chat/create-private-chat';
  static const getChats = '/chat/get-chats';
  static String getChatMessages(String roomId) =>
      '/chat/get-chat-messages/$roomId';
}
