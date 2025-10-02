import 'dart:async';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class WebSocketClient {
  WebSocketClient._();
  static final WebSocketClient I = WebSocketClient._();

  IO.Socket? _socket;
  Completer<void>? _connectCompleter;

  bool get isConnected => _socket?.connected ?? false;

  /// Connect (idempotent). Throws on failure.
  Future<void> connect({
    required String url, // e.g. https://muta-app-backend.onrender.com
    required String token, // JWT
    Map<String, dynamic>? query,
  }) async {
    // If already connecting, await the same future.
    if (_connectCompleter != null) return _connectCompleter!.future;

    // If a socket exists, tear it down first.
    await _teardown();

    _connectCompleter = Completer<void>();

    // final opts =
    //     IO.OptionBuilder()
    //         .setTransports(['websocket'])
    //         .enableReconnection()
    //         .setTimeout(10 * 1000) // 10s handshake timeout
    //         .setReconnectionAttempts(0) // 0 = infinite
    //         .setReconnectionDelay(500) // initial backoff 500ms
    //         .setReconnectionDelayMax(10 * 1000) // cap backoff at 10s
    //         .setRandomizationFactor(0.5) // jitter to avoid thundering herd
    //         // .setExtraHeaders({'Origin': url})
    //         .disableAddTrailingSlash()
    //         .setPath('')
    //         .setQuery({'token': token})
    //         .enableForceNew()
    //         .disableAutoConnect()
    //         .build();

    final s = IO.io(url);
    _socket = s;

    // --- Listeners
    s.onConnect((_) {
      // You’re online
      if (!(_connectCompleter?.isCompleted ?? true)) {
        _connectCompleter!.complete();
      }
    });

    s.onConnectError((err) {
      // First-time connect error should complete with error
      if (!(_connectCompleter?.isCompleted ?? true)) {
        _connectCompleter!.completeError(err ?? 'connect_error');
      }
    });

    s.onError((err) {
      // Log or surface as needed
      // print('socket error: $err');
    });

    s.onReconnectAttempt((attempt) {
      // print('reconnect attempt #$attempt');
    });

    s.onReconnect((_) {
      // print('reconnected');
    });

    s.onReconnectError((err) {
      // print('reconnect error: $err');
    });

    s.onDisconnect((reason) {
      // print('disconnected: $reason');
    });

    // Optional: tune heartbeat (depends on server defaults)
    s.io.options?['pingInterval'] = 25000; // ms
    s.io.options?['pingTimeout'] = 20000; // ms

    s.connect();

    // Await initial connect or failure
    try {
      await _connectCompleter!.future;
    } catch (e) {
      print(e);
    } finally {
      _connectCompleter = null; // reset after first connect completes
    }
  }

  Future<void> _teardown() async {
    if (_socket == null) return;
    try {
      _socket!.offAny(); // remove all listeners
      _socket!.disconnect();
      // Some versions expose close(); others use dispose();
      // Call both defensively; ignore if missing.
      // ignore: invalid_use_of_visible_for_testing_member
      _socket!.close();
      // ignore: invalid_use_of_visible_for_testing_member
      _socket!.dispose();
    } catch (_) {}
    _socket = null;
  }

  Future<void> disconnect() async => _teardown();

  /// Safe event subscription (remember to keep your own references if you need to `off`)
  void on(String event, void Function(dynamic) callback) {
    _socket?.on(event, callback);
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
}
