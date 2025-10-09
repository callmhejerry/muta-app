class UserJoinedModel {
  final String userId;
  final String message;

  UserJoinedModel({required this.message, required this.userId});

  factory UserJoinedModel.fromJson(Map<String, dynamic> json) {
    return UserJoinedModel(message: json['message'], userId: json['userId']);
  }
}
