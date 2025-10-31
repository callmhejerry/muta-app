import 'package:flutter/widgets.dart';

enum ForumMessageEntityStatus { sending, sent, failed }

class ForumMessageEntity extends ChangeNotifier {
  String id;
  final String forumId;
  final String content;
  final DateTime createdAt;
  final String? authorId;
  String authorName;
  final String? authorImage;
  int reactionsCount;
  final bool isDeletedByAdmin;
  ForumMessageEntityStatus messageStatus;
  bool isLiked;

  ForumMessageEntity({
    required this.forumId,
    required this.id,
    required this.content,
    required this.createdAt,
    required this.authorId,
    required this.authorName,
    required this.authorImage,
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
      authorId: json['authorId'],
      authorName: json['authorName'],
      authorImage: json['authorImage'],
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
    String? authorId,
    String? authorName,
    String? authorImage,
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
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorImage: authorImage ?? this.authorImage,
      reactionsCount: reactionsCount ?? this.reactionsCount,
      isDeletedByAdmin: isDeletedByAdmin ?? this.isDeletedByAdmin,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  String toString() {
    return 'ForumMessageEntity(id: $id, content: $content, createdAt: $createdAt, authorId: $authorId)';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'forumId': forumId,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'authorId': authorId,
      'authorName': authorName,
      'authorImage': authorImage,
      'reactionsCount': reactionsCount,
      'isLiked': isLiked,
      'messageStatus': messageStatus.name,
    };
  }

  static ForumMessageEntity sample = ForumMessageEntity(
    forumId: '121',
    id: '1',
    content: 'This is a sample tweet for the forum.',
    createdAt: DateTime.now(),
    authorId: 'author123',
    authorName: 'John Doe',
    authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
    reactionsCount: 10,
    messageStatus: ForumMessageEntityStatus.sending,
  );

  static List<ForumMessageEntity> sampleList = [
    ForumMessageEntity(
      id: '1',
      forumId: '32',
      messageStatus: ForumMessageEntityStatus.sending,
      content: 'This is a sample tweet for the forum.',
      createdAt: DateTime.now(),
      authorId: 'author123',
      authorName: 'John Doe',
      authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
      reactionsCount: 10,
    ),
    ForumMessageEntity(
      forumId: 'ere',
      id: '2',
      messageStatus: ForumMessageEntityStatus.sending,
      content: 'Another sample tweet for testing purposes.',
      createdAt: DateTime.now().subtract(Duration(days: 1)),
      authorId: 'author456',
      authorName: 'Jane Smith',
      authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
      reactionsCount: 5,
    ),
  ];
}
