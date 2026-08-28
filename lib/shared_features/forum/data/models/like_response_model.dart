class LikeResponseModel {
  final String messageId;
  final int likeCount;
  final bool likedByMe;

  LikeResponseModel({
    required this.likeCount,
    required this.likedByMe,
    required this.messageId,
  });

  factory LikeResponseModel.fromJson(Map<String, dynamic> json) {
    return LikeResponseModel(
      likeCount: json['likeCount'] ?? 0,
      likedByMe: json['likedByMe'] ?? false,
      messageId: json['messageId'] ?? '',
    );
  }
}
