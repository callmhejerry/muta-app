import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';

sealed class ChatBlocEvent {}

class ChatBlocEventSendMessage extends ChatBlocEvent {
  final String message;

  ChatBlocEventSendMessage({required this.message});
}

class ChatBlocEventReceiveMessage extends ChatBlocEvent {
  final ChatMessageEntity chatMessage;
  ChatBlocEventReceiveMessage({required this.chatMessage});
}

class ChatBlocEventLoadOlderMessage extends ChatBlocEvent {
  ChatBlocEventLoadOlderMessage();
}

class ChatBlocEventLoadNewMessage extends ChatBlocEvent {
  ChatBlocEventLoadNewMessage();
}

class ChatBlocEventAddReceivedMessages extends ChatBlocEvent {
  final List<ChatMessageEntity> receivedMessages;
  ChatBlocEventAddReceivedMessages({required this.receivedMessages});
}
