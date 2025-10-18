import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

class ChatSyncState {
  Map<String, List<ForumMessageEntity>> forumMessages;
  Map<String, List<ChatMessageEntity>> privateMessages;
  List<ChatListTileEntity> privateChats;
  bool isSyncingForumChat;
  bool isSyncingPrivateChat;

  ChatSyncState({
    required this.forumMessages,
    required this.privateChats,
    required this.privateMessages,
    required this.isSyncingForumChat,
    required this.isSyncingPrivateChat,
  });
}
