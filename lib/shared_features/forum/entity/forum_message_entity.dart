import 'package:flutter/widgets.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

enum ForumMessageEntityStatus { sending, sent, failed }

class ForumMessageEntity extends ChangeNotifier {
  String id;
  final String forumId;
  final String content;
  final DateTime createdAt;
  final UserEntity author;
  int reactionsCount;
  final bool isDeletedByAdmin;
  ForumMessageEntityStatus messageStatus;
  bool isLiked;

  ForumMessageEntity({
    required this.forumId,
    required this.id,
    required this.content,
    required this.createdAt,
    required this.author,
    required this.reactionsCount,
    required this.messageStatus,
    this.isDeletedByAdmin = false,
    this.isLiked = false,
  });

  factory ForumMessageEntity.fromJson(Map<String, dynamic> json) {
    return ForumMessageEntity(
      forumId: json['forumId'] ?? '',
      id: json['id'],
      content: json['content'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      author: UserEntity.fromJson(json['author']),
      reactionsCount: json['reactionsCount'],
      isLiked: json['isLiked'],
      messageStatus: ForumMessageEntityStatus.values.byName(
        json['messageStatus'],
      ),
    );
  }

  void updateLikeStatus(bool like) {
    isLiked = like;
    if (like) {
      reactionsCount++;
    } else {
      if (reactionsCount > 0) reactionsCount--;
    }
    notifyListeners();
  }

  void updateLikeCount(int count) {
    reactionsCount = count;
    notifyListeners();
  }

  void updateMessageStatus({
    required ForumMessageEntityStatus messageStatus,
    String? messageId,
  }) {
    this.messageStatus = messageStatus;
    if (messageId != null) {
      id = messageId;
    }
    notifyListeners();
  }

  ForumMessageEntity copyWith({
    String? id,
    String? content,
    DateTime? createdAt,
    UserEntity? author,
    int? reactionsCount,
    bool? isDeletedByAdmin,
    bool? isLiked,
    ForumMessageEntityStatus? messageStatus,
  }) {
    return ForumMessageEntity(
      forumId: forumId,
      id: id ?? this.id,
      messageStatus: messageStatus ?? this.messageStatus,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      author: author ?? this.author,
      reactionsCount: reactionsCount ?? this.reactionsCount,
      isDeletedByAdmin: isDeletedByAdmin ?? this.isDeletedByAdmin,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  String toString() {
    return 'ForumMessageEntity(id: $id, content: $content, createdAt: $createdAt, authorId: ${author.id})';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'forumId': forumId,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'author': author.toJson(),
      'reactionsCount': reactionsCount,
      'isLiked': isLiked,
      'messageStatus': messageStatus.name,
    };
  }
}
