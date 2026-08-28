import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';

class ChatMessageResponseDto {
  final String messageId;
  final String message;
  final String senderId;
  final DateTime createdAt;
  final String chatId;
  final List<String> readBy;

  ChatMessageResponseDto({
    required this.createdAt,
    required this.messageId,
    required this.message,
    required this.chatId,
    required this.senderId,
    required this.readBy,
  });

  factory ChatMessageResponseDto.fromJson(Map<String, dynamic> json) {
    final List<String> readyBy = switch (json['readBy']) {
      List<Map<String, dynamic>> value => List<Map<String, dynamic>>.from(
        value,
      ).map<String>((rb) => rb['_id']).toList(),
      List<String> value => value,
      _ => [],
    };

    final String senderId = switch (json['senderId']) {
      String value => value,
      Map<String, dynamic> value => value['_id'],
      _ => throw "Invalid sender id",
    };

    return ChatMessageResponseDto(
      chatId: json['roomId'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      messageId: json['_id'],
      message: json['message'],
      senderId: senderId,
      readBy: readyBy,
    );
  }

  static List<ChatMessageResponseDto> fromList(List messages) {
    return messages
        .map((message) => ChatMessageResponseDto.fromJson(message))
        .toList();
  }

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      readBy: readBy,
      chatId: chatId,
      createdAt: createdAt,
      id: messageId,
      message: message,
      senderId: senderId,
      messageStatus: ChatMessageStatus.sent,
    );
  }
}
