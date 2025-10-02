import 'dart:async';

import 'package:muta_app/client/app_client.dart';

class ForumDatasource {
  final AppClient appClient;
  ForumDatasource({required this.appClient});

  final StreamController<dynamic> _receiveGroupMessageController =
      StreamController<dynamic>.broadcast();
  final StreamController<dynamic> _userJoinedController =
      StreamController<dynamic>.broadcast();
  final StreamController<dynamic> _userLeftController =
      StreamController<dynamic>.broadcast();

  Stream<dynamic> get receiveGroupMessageStream =>
      _receiveGroupMessageController.stream;

  Stream<dynamic> get userJoinedStream => _userJoinedController.stream;
  Stream<dynamic> get userLeftStream => _userLeftController.stream;

  void sendGroupMessage({required Map<String, dynamic> messageData}) {}
}
