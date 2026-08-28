import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/forum/entity/forum_chat_entity.dart';

import '../../../forum/entity/grouped_messages.dart';

class ForumSyncBlocState {
  final ForumChatEntity? forumChatEntity;
  final StateStatus stateStatus;
  final StateStatus chatMessageStatus;
  final int unreadMessageCount;

  List<GroupedMessages> groupedMessages;
  final bool canFetchOlderMessage;
  final bool isFetchingOlderMessage;
  final dynamic error;
  final String? errorMessage;

  bool isInChatView;

  ForumSyncBlocState({
    required this.forumChatEntity,
    required this.stateStatus,
    required this.groupedMessages,
    required this.chatMessageStatus,
    required this.unreadMessageCount,
    this.isFetchingOlderMessage = false,
    this.canFetchOlderMessage = true,
    this.error,
    this.errorMessage,
    this.isInChatView = false,
  });

  ForumSyncBlocState copyWith({
    ForumChatEntity? forumChatEntity,
    StateStatus? stateStatus,
    StateStatus? chatMessageStatus,
    int? unreadMessageCount,
    List<GroupedMessages>? groupedMessages,
    bool? canFetchOlderMessage,
    bool? isFetchingOlderMessage,
    bool? isInChatView,
    dynamic error,
    String? errorMessage,
  }) {
    return ForumSyncBlocState(
      isFetchingOlderMessage:
          isFetchingOlderMessage ?? this.isFetchingOlderMessage,
      groupedMessages: groupedMessages ?? this.groupedMessages,
      forumChatEntity: forumChatEntity ?? this.forumChatEntity,
      stateStatus: stateStatus ?? this.stateStatus,
      unreadMessageCount: unreadMessageCount ?? this.unreadMessageCount,
      chatMessageStatus: chatMessageStatus ?? this.chatMessageStatus,
      canFetchOlderMessage: canFetchOlderMessage ?? this.canFetchOlderMessage,
      error: error,
      isInChatView: isInChatView ?? this.isInChatView,
      errorMessage: errorMessage,
    );
  }
}

/// logic for forum sync
/// 1. check if there is a last message
/// 2. if there is a last message
///       then fetch unread messages
///    else
///       fetch all messages
///
///
