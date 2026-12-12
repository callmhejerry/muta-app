import 'package:flutter/foundation.dart';
import 'dart:async';

import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/shared_features/forum/data/datasource/forum_endpoint.dart';
import 'package:muta_app/shared_features/forum/data/models/forum_message_model.dart';
import 'package:muta_app/shared_features/forum/data/models/forum_model.dart';

import 'package:muta_app/shared_features/forum/data/models/is_typing_model.dart';
import 'package:muta_app/shared_features/forum/data/models/like_response_model.dart';
import 'package:muta_app/shared_features/forum/data/models/user_joined_model.dart';
import 'package:muta_app/shared_features/forum/data/models/user_left_model.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/shared_features/forum/entity/forum_search_result_entity.dart';

class ForumDatasource {
  final AppClient appClient;
  final WebSocketClient webSocketClient = WebSocketClient.I;

  /// Ids of messages flagged or deleted by an admin (#26/#27).
  Stream<String> get messageRemovedStream =>
      webSocketClient.messageRemovedStream;
  ForumDatasource({required this.appClient});

  Stream<LikeResponseModel> get likeMessageStream => webSocketClient.messageLike
      .map((data) => LikeResponseModel.fromJson(data));

  /// A malformed event is skipped instead of raising a stream error.
  Stream<ForumMessageEntity> receiveGroupMessageStream(String id) =>
      webSocketClient.receiveMessageStream
          .where((m) => m['roomId'] == id)
          .expand<ForumMessageEntity>((data) {
            try {
              return [
                ForumMessageEntity.fromJson(
                  Map<String, dynamic>.from(data['message']),
                ),
              ];
            } catch (e) {
              debugPrint('Skipping forum event: $e');
              return const [];
            }
          });

  Stream<UserJoinedModel> get userJoinedStream => webSocketClient
      .userJoinedStream
      .map((data) => UserJoinedModel.fromJson(data));

  Stream<UserLeftModel> get userLeftStream => webSocketClient.userLeftStream
      .map((data) => UserLeftModel.fromJson(data));

  Stream<IsTypingModel> get isTypingStream => webSocketClient.userTypingStream
      .map((data) => IsTypingModel.fromJson(data));

  Future<String> sendGroupMessage({
    required String message,
    required String type,
    required String groupId,
  }) async {
    final data = {'roomId': groupId, 'message': message, 'type': type};
    final response = await appClient.post(
      path: ForumEndpoint.sendMessage,
      data: data,
    );

    return response['data']['message']['_id'];
  }

  void emitSendMessage({
    required String groupId,
    required Map<String, dynamic> data,
  }) {
    webSocketClient.emit('sendMessage', {
      'roomId': groupId,
      'type': 'text',
      'message': data,
    });
  }

  Future<void> deleteMessage({required String messageId}) async {
    await appClient.delete(path: ForumEndpoint.deleteMessage(messageId));
  }

  Future<bool> likeMessage({required String messageId}) async {
    await appClient.put(path: ForumEndpoint.likeUnlike(messageId));
    webSocketClient.emit('likeMessage', {'messageId': messageId});
    return true;
  }

  void joinForum({required String groupId}) {
    webSocketClient.emit("joinRoom", groupId);
  }

  void leaveRoom() {
    webSocketClient.emit('leaveRoom', ForumEndpoint.groupChatId);
  }

  Future<List<ForumMessageModel>> getGroupChatMessages({
    required String groupId,
    String? beforeTime,
    String? afterTime,
    int page = 1,
    int limit = 20,
  }) async {
    final param = {
      'afterTime': ?afterTime,
      'beforeTime': ?beforeTime,
      'page': page,
      'limit': limit,
    };

    final response = await appClient.get(
      path: ForumEndpoint.getGroupChatMessages(groupId),
      queryParameters: param,
    );

    return ForumMessageModel.fromList(response['data']['message']);
  }

  Future<ForumModel> getForum() async {
    final response = await appClient.get(path: ForumEndpoint.getGroupInfo);
    return ForumModel.fromJson(response['data']['message']);
  }

  Future<List<ForumSearchResultEntity>> searchMessage({
    required String roomId,
    required String searchQuery,
  }) async {
    final param = {'roomId': roomId, 'keyword': searchQuery};

    final response = await appClient.get(
      path: ForumEndpoint.searchMessage,
      queryParameters: param,
    );

    return ForumSearchResultEntity.fromList(response['data']['message']);
  }

  Future<List<ForumMessageModel>> getUnreadMessages({
    required String chatId,
  }) async {
    final param = {'roomId': chatId};
    final response = await appClient.get(
      path: ForumEndpoint.getUnreadMessages,
      queryParameters: param,
    );

    return ForumMessageModel.fromList(response['data']['message']);
  }
}
