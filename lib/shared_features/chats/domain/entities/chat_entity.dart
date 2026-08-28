import 'package:flutter/widgets.dart';

enum ChatMessageStatus { sending, sent, failed }

class ChatMessageEntity extends ChangeNotifier {
  String id;
  final String chatId;
  final String message;
  final DateTime createdAt;
  final String senderId;
  final List<String> readBy;
  ChatMessageStatus messageStatus;

  ChatMessageEntity({
    required this.createdAt,
    required this.chatId,
    required this.id,
    required this.message,
    required this.senderId,
    required this.messageStatus,
    required this.readBy,
  });

  void updateChatMessageStatus({
    required ChatMessageStatus messageStatus,
    String? messageId,
  }) {
    this.messageStatus = messageStatus;
    if (messageId != null) {
      id = messageId;
    }
    notifyListeners();
  }

  factory ChatMessageEntity.fromJson(Map<String, dynamic> json) {
    return ChatMessageEntity(
      chatId: json['chatId'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      id: json['id'],
      readBy: json['readBy'],
      message: json['message'],
      senderId: json['senderId'],
      messageStatus: ChatMessageStatus.values.byName(json['messageStatus']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'message': message,
      'senderId': senderId,
      'messageStatus': messageStatus.name,
      'readBy': readBy,
      'chatId': chatId,
    };
  }

  static List<ChatMessageEntity> fromList(List messages) {
    return messages
        .map((message) => ChatMessageEntity.fromJson(message))
        .toList();
  }

  static ChatMessageEntity sample = ChatMessageEntity(
    readBy: [],
    chatId: 'sdfdf',
    createdAt: DateTime.now(),
    id: "1232",
    message: "Hey there a new message just arrived",
    senderId: "12443",
    messageStatus: ChatMessageStatus.sent,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatMessageEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
