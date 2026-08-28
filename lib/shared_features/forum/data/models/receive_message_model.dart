class ReceiveMessageModel {
  final String roomId;
  final String userId;
  final String message;
  final DateTime createdAt;

  ReceiveMessageModel({
    required this.createdAt,
    required this.message,
    required this.roomId,
    required this.userId,
  });

  factory ReceiveMessageModel.fromJson(Map<String, dynamic> json) {
    return ReceiveMessageModel(
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      message: json['message'],
      roomId: json['roomId'],
      userId: json['userId'],
    );
  }
}
