import 'package:muta_app/features/chats/data/chat_datasource.dart';
import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';

abstract interface class IChatRepository {
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required DateTime afterTime,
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
}

class ChatRepository implements IChatRepository {
  final ChatDatasource chatDatasource;
  ChatRepository({required this.chatDatasource});

  @override
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required DateTime afterTime,
  }) async {
    final response = await chatDatasource.getChatMessages(
      chatId: chatId,
      afterTime: afterTime.toIso8601String(),
    );

    return [];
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

    return [];
  }

  @override
  Stream<ChatMessageEntity> incomingMessageStream({required String roomId}) =>
      chatDatasource.incomingNewMessageStream(roomId: roomId);

  @override
  Future<String> sendMessage({
    required ChatMessageEntity message,
    required String roomId,
    required String receiverId,
  }) async {
    return await chatDatasource.sendMessage(
      message: message,
      receiverId: receiverId,
      roomId: roomId,
    );
  }
}
