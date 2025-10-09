class MessagesReadModel {
  final String userId;
  final List<String> messagesId;

  MessagesReadModel({required this.messagesId, required this.userId});

  factory MessagesReadModel.fromJson(Map<String, dynamic> json) {
    return MessagesReadModel(
      messagesId: json['messageIds'],
      userId: json['userId'],
    );
  }
}
