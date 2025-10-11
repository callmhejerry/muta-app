import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

class ChatSyncState {
  Map<String, List<ForumMessageEntity>> forumMessages;
  Map<String, ChatMessageEntity> privateMessages;
  bool isSyncingForumChat;
  bool isSyncingPrivateChat;

  ChatSyncState({
    required this.forumMessages,
    required this.privateMessages,
    required this.isSyncingForumChat,
    required this.isSyncingPrivateChat,
  });
}
