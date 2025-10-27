class ForumSearchResultEntity {
  final String messageId;
  final String sender;
  final String content;
  final DateTime createdAt;

  ForumSearchResultEntity({
    required this.content,
    required this.createdAt,
    required this.messageId,
    required this.sender,
  });

  factory ForumSearchResultEntity.fromJson(Map<String, dynamic> json) {
    return ForumSearchResultEntity(
      content: json['message'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      messageId: json['_id'],
      sender:
          json['senderId']['firstName'] ??
          json['senderId']['lastName'] ??
          json['senderId']['email'] ??
          '',
    );
  }

  static List<ForumSearchResultEntity> fromList(List results) {
    return results
        .map((result) => ForumSearchResultEntity.fromJson(result))
        .toList();
  }
}
