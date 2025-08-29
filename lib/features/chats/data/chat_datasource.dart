import 'package:muta_app/client/app_client.dart';

class ChatDatasource {
  final AppClient appClient;

  ChatDatasource({required this.appClient});

  Future<dynamic> createChat({
    required String senderId, // the currentt user id,
    required String receiverId, // the coach id,
  }) async {
    final data = {};
  }

  Future<dynamic> getChats() async {}
  Future<dynamic> getChatMessages({required String chatId}) async {}
}
