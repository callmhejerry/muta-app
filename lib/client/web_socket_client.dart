import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';

import 'package:muta_app/shared_features/calls/domain/entities/call_entity.dart';
import 'package:muta_app/shared_features/calls/domain/entities/call_update.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

enum WebsocketConnectionState {
  connected,
  connecting,
  reconnecting,
  disconnected,
}

class WebSocketClient {
  WebSocketClient._();
  static final WebSocketClient I = WebSocketClient._();

  io.Socket? _socket;
  Completer<void>? _connectCompleter;

  bool get isConnected => _socket?.connected ?? false;
  WebsocketConnectionState? connectionState;

  void reconnect() {
    if (isConnected) return;
    connectionState = WebsocketConnectionState.reconnecting;
    _webSocketConnectedStateStreamController.add(
      WebsocketConnectionState.reconnecting,
    );
    _socket?.connect();
  }

  /// Connect (idempotent). Throws on failure.
  Future<void> connect({
    required String url, // e.g. https://muta-app-backend.onrender.com
    required String token, // JWT
    required String userId,
    Map<String, dynamic>? query,
  }) async {
    // If already connecting, await the same future.
    if (_connectCompleter != null) return _connectCompleter!.future;

    await _teardown();

    _connectCompleter = Completer<void>();

    final opts = io.OptionBuilder()
        .setTransports(['websocket'])
        .setAuth({'userId': userId})
        .enableReconnection()
        .setTimeout(10 * 1000)
        .setReconnectionAttempts(0)
        .setReconnectionDelay(500)
        .setReconnectionDelayMax(10 * 1000)
        .setRandomizationFactor(0.5)
        // .setExtraHeaders({'Origin': url})
        // .disableAddTrailingSlash()
        .setQuery({'token': token})
        .enableForceNew()
        .disableAutoConnect()
        .build();

    final s = io.io(url, opts);
    _socket = s;

    // --- Listeners
    registerEventListerners();
    s.onConnect((data) {
      // You’re online
      if (!(_connectCompleter?.isCompleted ?? true)) {
        _connectCompleter!.complete();
      }
      if (kDebugMode) {
        print("Websocket: Connected");
      }
      connectionState = WebsocketConnectionState.connected;
      _webSocketConnectedStateStreamController.add(
        WebsocketConnectionState.connected,
      );
    });

    s.onConnectError((err) {
      // First-time connect error should complete with error
      if (!(_connectCompleter?.isCompleted ?? true)) {
        _connectCompleter!.completeError(err ?? 'connect_error');
      }
    });

    s.onError((err) {
      debugPrint('WebSocket socket error: $err');

      Future.delayed(Duration(seconds: 3), () {
        reconnect();
      });
    });

    s.onReconnectAttempt((attempt) {
      debugPrint('Websocket reconnect attempt #$attempt');
    });

    s.onReconnect((data) {
      debugPrint('Websocket reconnected');
      connectionState = WebsocketConnectionState.reconnecting;
      _webSocketConnectedStateStreamController.add(
        WebsocketConnectionState.reconnecting,
      );
    });

    s.onReconnectError((err) {
      debugPrint('Websocket reconnect error: $err');
    });

    s.onDisconnect((reason) {
      debugPrint('Websocket disconnected: $reason');
      Future.delayed(Duration(seconds: 2), () {
        reconnect();
      });
    });

    // Optional: tune heartbeat (depends on server defaults)
    s.io.options?['pingInterval'] = 25000; // ms
    s.io.options?['pingTimeout'] = 20000; // ms

    s.connect();

    // Await initial connect or failure
    try {
      await _connectCompleter!.future;
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _connectCompleter = null; // reset after first connect completes
    }
  }

  Future<void> _teardown() async {
    if (_socket == null) return;
    try {
      _socket!.offAny(); // remove all listeners
      _socket!.disconnect();
      _socket!.close();
      _socket!.dispose();
    } catch (_) {}
    _socket = null;
  }

  Future<void> disconnect() async => _teardown();

  void on(String event, void Function(dynamic) callback) {
    _socket?.on(event, (data) {
      callback(data);
    });
  }

  void off(String event, [void Function(dynamic)? handler]) {
    if (handler != null) {
      _socket?.off(event, handler);
    } else {
      _socket?.off(event);
    }
  }

  void emit(String event, [dynamic data]) {
    _socket?.emit(event, data);
  }

  final StreamController<dynamic> _userJoinedController =
      StreamController.broadcast();
  final StreamController<dynamic> _messageReadController =
      StreamController.broadcast();
  final StreamController<dynamic> _callEndedController =
      StreamController.broadcast();

  final StreamController<dynamic> _userLeftController =
      StreamController.broadcast();
  final StreamController<dynamic> _receiveMessageController =
      StreamController.broadcast();
  final StreamController<dynamic> _userTypingController =
      StreamController.broadcast();
  final StreamController<dynamic> _nudgeReceivedController =
      StreamController.broadcast();
  final StreamController<dynamic> _messageLikeController =
      StreamController.broadcast();
  final StreamController<CallUpdate> _callStatusUpdate =
      StreamController.broadcast();

  /// Emits the message id when an admin flags or deletes a forum message.
  final StreamController<String> _messageRemovedController =
      StreamController.broadcast();

  final StreamController<WebsocketConnectionState>
  _webSocketConnectedStateStreamController = StreamController.broadcast();

  Stream<dynamic> get userJoinedStream => _userJoinedController.stream;
  Stream<dynamic> get messageReadStream => _messageReadController.stream;
  Stream<dynamic> get callEndedStream => _callEndedController.stream;
  Stream<dynamic> get userLeftStream => _userLeftController.stream;
  Stream<dynamic> get receiveMessageStream => _receiveMessageController.stream;
  Stream<dynamic> get userTypingStream => _userTypingController.stream;
  Stream<dynamic> get nudgeReceivedStream => _nudgeReceivedController.stream;
  Stream<dynamic> get messageLike => _messageLikeController.stream;
  Stream<CallUpdate> get callUpdateStatus => _callStatusUpdate.stream;
  Stream<String> get messageRemovedStream => _messageRemovedController.stream;
  Stream<WebsocketConnectionState> get websocketConnectionStateStream =>
      _webSocketConnectedStateStreamController.stream;

  void registerEventListerners() {
    _socket?.on("userJoined", (data) {
      _userJoinedController.add(data);
    });

    _socket?.on("messagesRead", (data) {
      _messageReadController.add(data);
    });

    _socket?.on("callStatusUpdated", (data) {
      log(
        "[Websocket Client] received a event $data from [update call] channel",
      );
      _callStatusUpdate.add(
        CallUpdate(
          callId: data['_id'],
          callStatus: CallStatus.values.byName(data['status']),
        ),
      );
    });

    _socket?.on("call_ended", _callEndedController.add);
    _socket?.on("userLeft", _userLeftController.add);
    _socket?.on("receiveMessage", (data) {
      _receiveMessageController.add(data);
    });
    _socket?.on('isTyping', _userTypingController.add);
    _socket?.on("messageLiked", (data) {
      _messageLikeController.add(data);
    });
    // #26/#27: flagged messages are hidden from users, deleted ones removed
    _socket?.on("messageFlagged", (data) {
      if (data is Map &&
          data['isFlagged'] == true &&
          data['messageId'] != null) {
        _messageRemovedController.add(data['messageId'].toString());
      }
    });
    _socket?.on("messageDeleted", (data) {
      if (data is Map && data['messageId'] != null) {
        _messageRemovedController.add(data['messageId'].toString());
      }
    });
  }
}
