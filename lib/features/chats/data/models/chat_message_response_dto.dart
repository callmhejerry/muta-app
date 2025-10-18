import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';

class ChatMessageResponseDto {
  final String messageId;
  final String message;
  final String senderId;
  final DateTime createdAt;
  final String chatId;

  ChatMessageResponseDto({
    required this.createdAt,
    required this.messageId,
    required this.message,
    required this.chatId,
    required this.senderId,
  });

  factory ChatMessageResponseDto.fromJson(Map<String, dynamic> json) {
    return ChatMessageResponseDto(
      chatId: json['roomId'],
      createdAt: DateTime.parse(json['createdAt']),
      messageId: json['_id'],
      message: json['message'],
      senderId: json['senderId']['_id'],
    );
  }
  static List<ChatMessageResponseDto> fromList(List messages) {
    return messages
        .map((message) => ChatMessageResponseDto.fromJson(message))
        .toList();
  }

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      chatId: chatId,
      createdAt: createdAt,
      id: messageId,
      message: message,
      senderId: senderId,
      messageStatus: ChatMessageStatus.sent,
    );
  }
}
