class IsTypingModel {
  final String senderId;
  final bool isTyping;

  IsTypingModel({required this.isTyping, required this.senderId});

  factory IsTypingModel.fromJson(Map<String, dynamic> json) {
    return IsTypingModel(
      isTyping: json['isTyping'],
      senderId: json['senderId'],
    );
  }
}
