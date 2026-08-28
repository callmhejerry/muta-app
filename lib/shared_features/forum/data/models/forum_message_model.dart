import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';

class ForumMessageModel {
  final String id;
  final String roomId;
  final List<String> readBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String messageType;
  final MessageSender? sender;
  final String message;
  final int likesCount;
  final bool isLikedByMe;

  ForumMessageModel({
    required this.id,
    required this.roomId,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
    required this.messageType,
    required this.sender,
    required this.message,
    required this.likesCount,
    required this.isLikedByMe,
  });

  factory ForumMessageModel.fromJson(Map<String, dynamic> json) {
    final MessageSender? sender = switch (json['senderId']) {
      Map<String, dynamic> value => MessageSender.fromJson(value),
      _ => null,
    };
    final List<String> readyBy = switch (json['readBy']) {
      List<Map<String, dynamic>> value => List<Map<String, dynamic>>.from(
        value,
      ).map<String>((rb) => rb['_id']).toList(),
      List<String> value => value,
      _ => [],
    };

    return ForumMessageModel(
      likesCount: json['likeCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      id: json['_id'] ?? '',
      messageType: json['type'] ?? 'text',
      message: json['message'] ?? '',
      sender: sender,
      readBy: readyBy,
      roomId: json['roomId'] ?? '',
      isLikedByMe: json['isLikedByMe'] ?? false,
      updatedAt: DateTime.parse(json['updatedAt']).toLocal(),
    );
  }

  static List<ForumMessageModel> fromList(List messages) {
    return messages.map((m) => ForumMessageModel.fromJson(m)).toList();
  }

  static ForumMessageModel sample = ForumMessageModel(
    updatedAt: DateTime.now(),
    createdAt: DateTime.now(),
    id: '',
    isLikedByMe: false,
    likesCount: 0,
    message: '',
    messageType: 'text',
    readBy: [],
    roomId: '',
    sender: MessageSender(
      id: '',
      image: null,
      firstName: 'unknown',
      lastName: '',
    ),
  );

  ForumMessageEntity toEntity() {
    return ForumMessageEntity(
      forumId: roomId,
      id: id,
      content: message,
      createdAt: createdAt,
      authorId: sender?.id,
      authorName: sender?.firstName ?? "Unknown",
      authorImage: sender?.image,
      reactionsCount: likesCount,
      messageStatus: ForumMessageEntityStatus.sent,
    );
  }

  ForumMessageModel copyWith({String? message}) {
    return ForumMessageModel(
      id: id,
      roomId: roomId,
      readBy: readBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
      messageType: messageType,
      sender: sender,
      message: message ?? this.message,
      likesCount: likesCount,
      isLikedByMe: isLikedByMe,
    );
  }
}

class MessageSender {
  final String id;
  final String firstName;
  final String lastName;
  final String? image;

  MessageSender({
    required this.id,
    required this.image,
    required this.firstName,
    required this.lastName,
  });

  factory MessageSender.fromJson(Map<String, dynamic> json) {
    return MessageSender(
      id: json['_id'],
      image: json['image']['imageUrl'],
      firstName: json['firstName'] ?? json['email'] ?? 'unknown',
      lastName: json['lastName'] ?? json['email'] ?? 'unknown',
    );
  }

  static List<MessageSender> fromList(List readby) {
    return readby.map((rb) => MessageSender.fromJson(rb)).toList();
  }
}
