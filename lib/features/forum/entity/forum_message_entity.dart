class ForumMessageEntity {
  final String id;
  final String content;
  final DateTime createdAt;
  final String authorId;
  final String authorName;
  final String? authorImage;
  final int reactionsCount;
  final bool isDeletedByAdmin;

  final bool isLiked;

  ForumMessageEntity({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.authorId,
    required this.authorName,
    required this.authorImage,
    required this.reactionsCount,
    this.isDeletedByAdmin = false,
    this.isLiked = false,
  });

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
  }) {
    return ForumMessageEntity(
      id: id ?? this.id,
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

  static ForumMessageEntity sample = ForumMessageEntity(
    id: '1',
    content: 'This is a sample tweet for the forum.',
    createdAt: DateTime.now(),
    authorId: 'author123',
    authorName: 'John Doe',
    authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
    reactionsCount: 10,
  );

  static List<ForumMessageEntity> sampleList = [
    ForumMessageEntity(
      id: '1',
      content: 'This is a sample tweet for the forum.',
      createdAt: DateTime.now(),
      authorId: 'author123',
      authorName: 'John Doe',
      authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
      reactionsCount: 10,
    ),
    ForumMessageEntity(
      id: '2',
      content: 'Another sample tweet for testing purposes.',
      createdAt: DateTime.now().subtract(Duration(days: 1)),
      authorId: 'author456',
      authorName: 'Jane Smith',
      authorImage: 'https://images.app.goo.gl/i2BssBqPcCBzqQ859',
      reactionsCount: 5,
    ),
  ];
}
