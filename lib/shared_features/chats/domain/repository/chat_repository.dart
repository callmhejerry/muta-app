import 'package:flutter/material.dart';
import 'package:muta_app/shared_features/chats/data/chat_datasource.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

abstract interface class IChatRepository {
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required String? afterTime,
  });

  Future<List<ChatMessageEntity>> getOlderMessages({
    required String chatId,
    required DateTime beforeTime,
    int limit = 50,
  });

  Stream<ChatMessageEntity> incomingMessageStream({required String roomId});

  Future<String> sendMessage({
    required ChatMessageEntity message,
    required String roomId,
    required String receiverId,
  });

  Future<List<ChatListTileEntity>> getChatList();
  Future<List<ChatMessageEntity>> getUnreadMessage({required String chatId});

  void markMessageAsRead({required String chatId});
  void joinChat({required String chatId});
}

class ChatRepository implements IChatRepository {
  final ChatDatasource chatDatasource;
  ChatRepository({required this.chatDatasource});

  @override
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required String? afterTime,
  }) async {
    final response = await chatDatasource.getChatMessages(
      chatId: chatId,
      afterTime: afterTime,
    );

    return response.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<ChatMessageEntity>> getOlderMessages({
    required String chatId,
    required DateTime beforeTime,
    int limit = 50,
  }) async {
    final response = await chatDatasource.getChatMessages(
      chatId: chatId,
      beforeTime: beforeTime.toIso8601String(),
      limit: limit,
    );

    return response.map((e) => e.toEntity()).toList();
  }

  @override
  Stream<ChatMessageEntity> incomingMessageStream({required String roomId}) =>
      chatDatasource
          .incomingNewMessageStream(roomId: roomId)
          .map((message) => message.toEntity());

  @override
  Future<String> sendMessage({
    required ChatMessageEntity message,
    required String roomId,
    required String receiverId,
  }) async {
    final respones = await chatDatasource.sendMessage(
      message: message,
      receiverId: receiverId,
      roomId: roomId,
    );
    return respones.id;
  }

  @override
  Future<List<ChatListTileEntity>> getChatList() async {
    final userId = sl<IUserRepository>().user!.id;
    final response = await chatDatasource.getPrivateChats();

    final chats = <ChatListTileEntity>[];

    for (var chat in response) {
      if (chat.pariticipants.isNotEmpty) {
        try {
          final participant = chat.pariticipants.firstWhere(
            (p) => p.id != userId,
          );

          chats.add(
            ChatListTileEntity(
              createdAt: chat.createdAt,
              chatMessages: null,
              chatId: chat.id,
              receiver: participant.toUserEntity(),
            ),
          );
        } catch (e) {
          debugPrint('error getting participant: $e');
        }
      }
    }
    return chats;
  }

  @override
  void joinChat({required String chatId}) {
    chatDatasource.joinForum(chatId: chatId);
  }

  @override
  Future<List<ChatMessageEntity>> getUnreadMessage({
    required String chatId,
  }) async {
    final response = await chatDatasource.getUnreadMessages(chatId: chatId);
    return response.map((cm) => cm.toEntity()).toList();
  }

  @override
  void markMessageAsRead({required String chatId}) {
    chatDatasource.markMessageAsRead(chatId: chatId);
  }
}
