import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'web_socket_client.dart';

class NetworkBinding {
  static StreamSubscription<List<ConnectivityResult>>? _sub;

  static void start(WebSocketClient socket) {
    _sub?.cancel();
    _sub = Connectivity().onConnectivityChanged.listen((result) {
      final online = !result.contains(ConnectivityResult.none);
      if (online && !socket.isConnected) {
        // Trigger a connect/reconnect attempt
        socket.reconnect();
      }
    });
  }

  static Future<void> stop() async => _sub?.cancel();
}
