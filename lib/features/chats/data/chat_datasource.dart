import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/features/chats/data/chat_endpoint.dart';
import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';

class ChatDatasource {
  final AppClient appClient;
  final WebSocketClient webSocketClient = WebSocketClient.I;

  ChatDatasource({required this.appClient});

  Future<dynamic> createChat({
    required String senderId, // the currentt user id,
    required String receiverId, // the coach id,
  }) async {}

  Future<dynamic> getChats() async {}

  Future<dynamic> getChatMessages({
    required String chatId,
    String? beforeTime,
    String? afterTime,
    int limit = 50,
  }) async {
    final param = {
      if (afterTime != null) 'afterTime': afterTime,
      if (beforeTime != null) 'beforeTime': beforeTime,
      'limit': limit,
    };

    final response = await appClient.get(
      path: ChatEndpoint.getChatMessages(chatId),
      queryParameters: param,
    );

    return response;
  }

  Stream<ChatMessageEntity> incomingNewMessageStream({
    required String roomId,
  }) =>
      webSocketClient.receiveMessageStream.map((m) => ChatMessageEntity.sample);

  Future<dynamic> sendMessage({
    required ChatMessageEntity message,
    required String receiverId,
    required String roomId,
  }) async {
    final data = {
      'roomId': roomId,
      'receiverId': receiverId,
      'message': message.message,
      'type': 'text',
    };
    final response = await appClient.post(
      path: ChatEndpoint.sendMessage,
      data: data,
    );

    return response;
  }
}
