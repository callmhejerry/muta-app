import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';

sealed class PrivateChatSyncBlocEvent {}

class PrivateChatSyncBlocEventSyncPrivateChat
    extends PrivateChatSyncBlocEvent {}

class PrivateChatSyncBlocEventSyncPrivateChatMessages
    extends PrivateChatSyncBlocEvent {
  final ChatListTileEntity privateChat;
  PrivateChatSyncBlocEventSyncPrivateChatMessages({required this.privateChat});
}

class PrivateChatSyncBlocEventHandleIncomingMessage
    extends PrivateChatSyncBlocEvent {
  final ChatMessageEntity message;
  PrivateChatSyncBlocEventHandleIncomingMessage({required this.message});
}

class PrivateChatSyncBlocEventMarkMessagesAsRead
    extends PrivateChatSyncBlocEvent {
  final String chatId;
  PrivateChatSyncBlocEventMarkMessagesAsRead({required this.chatId});
}

class PrivateChatSyncBlocEventSendChatMessage extends PrivateChatSyncBlocEvent {
  final String chatId;
  final String message;
  final String receiverId;

  PrivateChatSyncBlocEventSendChatMessage({
    required this.chatId,
    required this.message,
    required this.receiverId,
  });
}

class PrivateChatSyncBlocEventResendChatMessage
    extends PrivateChatSyncBlocEvent {
  final ChatMessageEntity messageEntity;

  PrivateChatSyncBlocEventResendChatMessage({required this.messageEntity});
}
