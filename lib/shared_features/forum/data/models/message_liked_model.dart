class MessageLikedModel {
  final String messageId;
  final List<String> likes;
  final String likedBy;
  final String action;

  MessageLikedModel({
    required this.action,
    required this.likedBy,
    required this.likes,
    required this.messageId,
  });

  factory MessageLikedModel.fromJson(Map<String, dynamic> json) {
    return MessageLikedModel(
      action: json['action'],
      likedBy: json['likedBy'],
      likes: List<String>.from(json['likes']),
      messageId: json['messageId'],
    );
  }
}
