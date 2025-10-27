import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';

class PrivateMessageResponseDto {
  final String id;
  final String roomId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String messageType;
  final String senderId;
  final String message;
  final int likesCount;
  final bool isLikedByMe;
  final List<String> readBy;

  PrivateMessageResponseDto({
    required this.id,
    required this.roomId,
    required this.createdAt,
    required this.updatedAt,
    required this.messageType,
    required this.senderId,
    required this.message,
    required this.likesCount,
    required this.readBy,
    required this.isLikedByMe,
  });

  factory PrivateMessageResponseDto.fromJson(Map<String, dynamic> json) {
    final readyBy =
        json['readBy'] is List
            ? List<String>.from(json['readBy'])
            : List<Map<String, dynamic>>.from(
              json['readBy'],
            ).map<String>((rb) => rb['_id']).toList();

    return PrivateMessageResponseDto(
      likesCount: json['likeCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      id: json['_id'] ?? '',
      readBy: readyBy,
      messageType: json['type'] ?? 'text',
      message: json['message'] ?? '',
      senderId: json['senderId'],
      roomId: json['roomId'] ?? '',
      isLikedByMe: json['isLikedByMe'] ?? false,
      updatedAt: DateTime.parse(json['updatedAt']).toLocal(),
    );
  }

  static List<PrivateMessageResponseDto> fromList(List messages) {
    return messages.map((m) => PrivateMessageResponseDto.fromJson(m)).toList();
  }

  PrivateMessageResponseDto copyWith({String? message}) {
    return PrivateMessageResponseDto(
      readBy: readBy,
      id: id,
      roomId: roomId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      messageType: messageType,
      senderId: senderId,
      message: message ?? this.message,
      likesCount: likesCount,
      isLikedByMe: isLikedByMe,
    );
  }

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      readBy: readBy,
      createdAt: createdAt,
      chatId: roomId,
      id: id,
      message: message,
      senderId: senderId,
      messageStatus: ChatMessageStatus.sent,
    );
  }
}
