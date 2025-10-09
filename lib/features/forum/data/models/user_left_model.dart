class UserLeftModel {
  final String userId;
  final String message;
  UserLeftModel({required this.message, required this.userId});

  factory UserLeftModel.fromJson(Map<String, dynamic> json) {
    return UserLeftModel(message: json['message'], userId: json['userId']);
  }
}
