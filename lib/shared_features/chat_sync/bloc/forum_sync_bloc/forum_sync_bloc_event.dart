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

class ForumSyncBlocEventIsInChatView extends ForumSyncBlocEvent {
  final bool isInChatView;

  ForumSyncBlocEventIsInChatView({required this.isInChatView});
}
