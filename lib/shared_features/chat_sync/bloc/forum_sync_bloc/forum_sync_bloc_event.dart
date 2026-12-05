import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';

sealed class ForumSyncBlocEvent {}

class ForumSyncBlocEventSyncForumChat extends ForumSyncBlocEvent {}

class ForumSyncBlocEventFetchChatMessages extends ForumSyncBlocEvent {
  final String forumChatId;

  ForumSyncBlocEventFetchChatMessages({required this.forumChatId});
}

class ForumSyncBlocEventHandleIncomingForumMessage extends ForumSyncBlocEvent {
  final ForumMessageEntity forumMessageEntity;

  ForumSyncBlocEventHandleIncomingForumMessage({
    required this.forumMessageEntity,
  });
}

class ForumSyncBlocEventSendMessage extends ForumSyncBlocEvent {
  final String message;

  ForumSyncBlocEventSendMessage({required this.message});
}

class ForumSyncBlocEventResendMessage extends ForumSyncBlocEvent {
  final ForumMessageEntity forumMessageEntity;

  ForumSyncBlocEventResendMessage({required this.forumMessageEntity});
}

class ForumSyncBlocEventToggleLikeMessage extends ForumSyncBlocEvent {
  final ForumMessageEntity message;
  ForumSyncBlocEventToggleLikeMessage({required this.message});
}

class ForumSyncBlocEventOnSocketReconnect extends ForumSyncBlocEvent {
  ForumSyncBlocEventOnSocketReconnect();
}

class ForumSyncBlocEventFetchOlderMessage extends ForumSyncBlocEvent {}

class ForumSyncBlocEventMarkMessageAsRead extends ForumSyncBlocEvent {}

/// A message was flagged or deleted (by an admin, or deleted by its author).
class ForumSyncBlocEventRemoveMessage extends ForumSyncBlocEvent {
  final String messageId;
  ForumSyncBlocEventRemoveMessage({required this.messageId});
}

/// The current user deletes one of their own messages.
class ForumSyncBlocEventDeleteOwnMessage extends ForumSyncBlocEvent {
  final ForumMessageEntity message;
  ForumSyncBlocEventDeleteOwnMessage({required this.message});
}

class ForumSyncBlocEventIsInChatView extends ForumSyncBlocEvent {
  final bool isInChatView;

  ForumSyncBlocEventIsInChatView({required this.isInChatView});
}
