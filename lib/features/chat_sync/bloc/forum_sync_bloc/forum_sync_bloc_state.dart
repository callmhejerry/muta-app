import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/forum/entity/forum_chat_entity.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

import '../../../forum/entity/grouped_messages.dart';

class ForumSyncBlocState {
  final ForumChatEntity? forumChatEntity;
  final StateStatus stateStatus;
  final StateStatus chatMessageStatus;
  final List<ForumMessageEntity>? unreadMessageCount;

  List<GroupedMessages> groupedMessages;
  final bool canFetchOlderMessage;
  final bool isFetchingOlderMessage;
  final dynamic error;
  final String? errorMessage;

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
  });

  ForumSyncBlocState copyWith({
    ForumChatEntity? forumChatEntity,
    StateStatus? stateStatus,
    StateStatus? chatMessageStatus,
    List<ForumMessageEntity>? unreadMessageCount,
    List<GroupedMessages>? groupedMessages,
    bool? canFetchOlderMessage,
    bool? isFetchingOlderMessage,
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