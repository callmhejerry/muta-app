import 'dart:async';

import 'package:muta_app/shared_features/forum/data/datasource/forum_datasource.dart';
import 'package:muta_app/shared_features/forum/data/models/like_response_model.dart';
import 'package:muta_app/shared_features/forum/entity/forum_chat_entity.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/shared_features/forum/entity/forum_search_result_entity.dart';

abstract class ForumRepository {
  Future<List<ForumMessageEntity>> getLatestMessages({
    int limit = 20,
    required String groupId,
    required String? afterTime,
  });
  Future<List<ForumMessageEntity>> getOlderMessages({
    required String beforeTime,
    required String groupId,
    int limit = 20,
  });
  Future<String> sendMessage({
    required String content,
    required String groupId,
  });
  Future<bool> toggleLike({required String messageId, required bool isLiking});

  Future<ForumChatEntity> getForum();
  void joinRoom({required String roomId});

  Future<List<ForumSearchResultEntity>> searchForMessage({
    required String searchQuery,
    required String roomId,
  });
  void emitSendMessage({
    required String groupId,
    required Map<String, dynamic> data,
  });

  Future<List<ForumMessageEntity>> getUnreadMessages({
    required String forumChatId,
  });

  Stream<ForumMessageEntity> newMessagesStream(String roomId);
  Stream<ForumMessageEntity> get messageUpdatesStream;
  Stream<LikeResponseModel> get likeMessageStream;

  /// Ids of messages that must disappear (flagged or deleted).
  Stream<String> get messageRemovedStream;

  /// Delete one of your own messages.
  Future<void> deleteMessage({required String messageId});
}

class ForumRepositoryImpl implements ForumRepository {
  final ForumDatasource forumDatasource;

  ForumRepositoryImpl({required this.forumDatasource});

  @override
  Future<List<ForumMessageEntity>> getLatestMessages({
    int limit = 20,
    required String groupId,
    required String? afterTime,
  }) async {
    final response = await forumDatasource.getGroupChatMessages(
      groupId: groupId,
      afterTime: afterTime,
    );

    return response.map((m) {
      return ForumMessageEntity(
        forumId: m.roomId,
        id: m.id,
        content: m.message,
        createdAt: m.createdAt,
        author: m.sender.toUserEntity(),
        reactionsCount: m.likesCount,
        messageStatus: ForumMessageEntityStatus.sent,
        isLiked: m.isLikedByMe,
      );
    }).toList();
  }

  @override
  Future<List<ForumMessageEntity>> getOlderMessages({
    required String beforeTime,
    required String groupId,
    int limit = 20,
  }) async {
    final response = await forumDatasource.getGroupChatMessages(
      groupId: groupId,
      beforeTime: beforeTime,
    );

    return response.map((m) => m.toEntity()).toList();
  }

  @override
  Future<String> sendMessage({
    required String content,
    required String groupId,
    String? replyToMessageId,
  }) async {
    final resposne = await forumDatasource.sendGroupMessage(
      message: content,
      type: "text",
      groupId: groupId,
    );
    return resposne;
  }

  @override
  Future<bool> toggleLike({
    required String messageId,
    required bool isLiking,
  }) async {
    return forumDatasource.likeMessage(messageId: messageId);
  }

  @override
  Stream<ForumMessageEntity> newMessagesStream(String roomId) {
    return forumDatasource.receiveGroupMessageStream(roomId);
  }

  @override
  Stream<ForumMessageEntity> get messageUpdatesStream {
    // Return stream of message updates from WebSocket/Firebase/etc.
    return const Stream.empty();
  }

  @override
  Future<List<ForumSearchResultEntity>> searchForMessage({
    required String roomId,
    required String searchQuery,
  }) async {
    return await forumDatasource.searchMessage(
      roomId: roomId,
      searchQuery: searchQuery,
    );
  }

  @override
  Future<ForumChatEntity> getForum() async {
    final response = await forumDatasource.getForum();
    return response.toForumChatEntity();
  }

  @override
  void emitSendMessage({
    required Map<String, dynamic> data,
    required String groupId,
  }) {
    forumDatasource.emitSendMessage(data: data, groupId: groupId);
  }

  @override
  void joinRoom({required String roomId}) {
    forumDatasource.joinForum(groupId: roomId);
  }

  @override
  Stream<LikeResponseModel> get likeMessageStream =>
      forumDatasource.likeMessageStream;

  @override
  Stream<String> get messageRemovedStream =>
      forumDatasource.messageRemovedStream;

  @override
  Future<void> deleteMessage({required String messageId}) =>
      forumDatasource.deleteMessage(messageId: messageId);

  @override
  Future<List<ForumMessageEntity>> getUnreadMessages({
    required String forumChatId,
  }) async {
    final response = await forumDatasource.getUnreadMessages(
      chatId: forumChatId,
    );
    return response.map((fm) => fm.toEntity()).toList();
  }
}
