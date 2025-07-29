import 'package:muta_app/client/app_client.dart';

class ChatDatasource {
  final AppClient appClient;

  ChatDatasource({required this.appClient});

  Future<dynamic> createChat() async {}
  Future<dynamic> getChats() async {}
  Future<dynamic> getChatMessages({required String chatId}) async {}
}
