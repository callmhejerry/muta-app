import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/shared_features/chats/data/chat_endpoint.dart';
import 'package:muta_app/shared_features/chats/data/models/chat_message_response_dto.dart';
import 'package:muta_app/shared_features/chats/data/models/private_chat_response_dto.dart';
import 'package:muta_app/shared_features/chats/data/models/private_message_response_dto.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';

class ChatDatasource {
  final AppClient appClient;
  final WebSocketClient webSocketClient = WebSocketClient.I;

  ChatDatasource({required this.appClient});

  Future<dynamic> createChat({
    required String senderId, // the currentt user id,
    required String receiverId, // the coach id,
  }) async {}

  Future<List<ChatMessageResponseDto>> getUnreadMessages({
    required String chatId,
  }) async {
    final param = {'roomId': chatId};
    final response = await appClient.get(
      path: ChatEndpoint.getUnreadMessages,
      queryParameters: param,
    );
    return ChatMessageResponseDto.fromList(response['data']['message']);
  }

  void markMessageAsRead({required String chatId}) {
    webSocketClient.emit('markAsRead', {'roomId': chatId});
  }

  Future<List<ChatMessageResponseDto>> getChatMessages({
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

    return ChatMessageResponseDto.fromList(response['data']['message']);
  }

  Future<List<PrivateChatResponseDto>> getPrivateChats() async {
    final response = await appClient.get(path: ChatEndpoint.getChats);
    return PrivateChatResponseDto.toList(response['data']['message']);
  }

  Stream<PrivateMessageResponseDto> incomingNewMessageStream({
    required String roomId,
  }) => webSocketClient.receiveMessageStream
      .where((m) => m['roomId'] == roomId)
      .map((m) => PrivateMessageResponseDto.fromJson(m['message']));

  void joinForum({required String chatId}) {
    webSocketClient.emit("joinRoom", chatId);
  }

  Future<PrivateMessageResponseDto> sendMessage({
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

    webSocketClient.emit('sendMessage', {
      'roomId': roomId,
      'type': 'text',
      'message': response['data']['message'],
    });

    return PrivateMessageResponseDto.fromJson(response['data']['message']);
  }
}
