class CallUserEntity {
  final String userId;
  final String userName;
  final String? imageUrl;
  // final int? agoraUid;

  CallUserEntity({
    required this.userId,
    required this.userName,
    required this.imageUrl,
    // required this.agoraUid,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'imageUrl': imageUrl,
      // 'agoraUid': agoraUid,
    };
  }

  static CallUserEntity fromJson(Map<String, dynamic> json) {
    return CallUserEntity(
      userId: json['userId'],
      userName: json['userName'],
      imageUrl: json['imageUrl'],
      // agoraUid: json['agoraUid'],
    );
  }
}
