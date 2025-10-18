import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

sealed class ChatSyncBlocEvent {}

class ChatSyncBlocEventSyncForumChat extends ChatSyncBlocEvent {}

class ChatSyncBlocEventSyncPrivateChat extends ChatSyncBlocEvent {}

class ChatSyncBlocEventAddNewMessageToForum extends ChatSyncBlocEvent {
  final ForumMessageEntity forumMessageEntity;
  ChatSyncBlocEventAddNewMessageToForum({required this.forumMessageEntity});
}

class ChatSyncBlocEventAddNewMessageToPrivateChat extends ChatSyncBlocEvent {
  final ChatMessageEntity chatMessageEntity;
  ChatSyncBlocEventAddNewMessageToPrivateChat({
    required this.chatMessageEntity,
  });
}

class ChatSyncBlocEventSyncPrivateChatMessages extends ChatSyncBlocEvent {
  final ChatListTileEntity privateChat;
  ChatSyncBlocEventSyncPrivateChatMessages({required this.privateChat});
}
