import 'package:muta_app/features/chats/data/chat_datasource.dart';
import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

abstract interface class IChatRepository {
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required DateTime? afterTime,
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
  void joinChat({required String chatId});
}

class ChatRepository implements IChatRepository {
  final ChatDatasource chatDatasource;
  ChatRepository({required this.chatDatasource});

  @override
  Future<List<ChatMessageEntity>> getLatestMessages({
    required String chatId,
    required DateTime? afterTime,
  }) async {
    final response = await chatDatasource.getChatMessages(
      chatId: chatId,
      afterTime: afterTime?.toIso8601String(),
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
    final userId = sl<UserRepository>().user!.id;
    final response = await chatDatasource.getPrivateChats();

    final chats = <ChatListTileEntity>[];

    for (var chat in response) {
      final participant = chat.pariticipants.firstWhere((p) => p.id != userId);

      chats.add(
        ChatListTileEntity(
          receiverId: participant.id,
          receiverName: "${participant.firstName} ${participant.lastName}",
          lastMessage: null,
          chatId: chat.id,
          lastMessageTime: null,
          image: participant.image,
          isVerified: participant.isVerified,
        ),
      );
    }
    return chats;
  }

  @override
  void joinChat({required String chatId}) {
    chatDatasource.joinForum(chatId: chatId);
  }
}
