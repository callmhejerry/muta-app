import 'dart:async';

import 'package:dio/dio.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/router/router.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final AuthKeyManager authKeyManager;

  bool _isRefreshing = false;
  final List<Function()> _requestQueue = [];

  AuthInterceptor(this.dio, this.authKeyManager);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await authKeyManager.loadAuthKey();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // An admin suspended or deactivated this account: sign out with the
    // server's message instead of failing every screen.
    final blockedMessage = _accountBlockedMessage(err);
    if (blockedMessage != null) {
      _clearSession(title: 'Account unavailable', message: blockedMessage);
      return handler.next(err);
    }
    if (_shouldRefresh(err)) {
      final originalRequest = err.requestOptions;

      if (!_isRefreshing) {
        _isRefreshing = true;

        try {
          final newToken = await _refreshToken();
          if (newToken != null) {
            await authKeyManager.setAuthKey(newToken);

            // Retry queued requests
            for (final queued in _requestQueue) {
              queued();
            }
            _requestQueue.clear();

            // Retry the original request
            final cloneReq = await _retry(originalRequest);
            return handler.resolve(cloneReq);
          } else {
            _clearSession();
            return handler.next(err);
          }
        } catch (e) {
          _clearSession();
          return handler.next(err);
        } finally {
          _isRefreshing = false;
        }
      } else {
        // Queue the request until token refresh is complete
        final responseCompleter = Completer<Response>();
        _requestQueue.add(() async {
          try {
            final clonedResponse = await _retry(originalRequest);
            responseCompleter.complete(clonedResponse);
          } catch (e) {
            responseCompleter.completeError(e);
          }
        });
        return handler.resolve(await responseCompleter.future);
      }
    }

    return handler.next(err);
  }

  String? _accountBlockedMessage(DioException err) {
    if (err.response?.statusCode != 403) return null;
    final body = err.response?.data;
    final data = body is Map ? body['data'] : null;
    if (data is! Map) return null;
    final code = data['code'];
    if (code != 'ACCOUNT_SUSPENDED' && code != 'ACCOUNT_DEACTIVATED') {
      return null;
    }
    // Sign-in attempts show the message on the login screen instead.
    if (err.requestOptions.path.contains('/auth/')) return null;
    return data['error']?.toString() ?? 'Your account is not available.';
  }

  bool _shouldRefresh(DioException err) {
    return err.response?.statusCode == 401 &&
        err.requestOptions.path != '/auth/refresh'; // Avoid infinite loop
  }

  Future<String?> _refreshToken() async {
    final refreshToken = await authKeyManager.loadRefreshKey();
    if (refreshToken == null) return null;

    try {
      final response = await dio.post(
        '/auth/refresh-token',
        data: {'refresh_token': refreshToken},
      );

      return response.data['access_token'];
    } catch (e) {
      return null;
    }
  }

  Future<Response> _retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );

    return dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  void _clearSession({
    String title = 'Session Expired',
    String message = 'Please log in again',
  }) {
    showErrorMessage(message, title: title, error: '', stackTrace: null);
    authKeyManager.clearAuthKey(); // or only delete tokens
    const WelcomeRoute().go(
      AppRouter.router.routerDelegate.navigatorKey.currentContext!,
    );

    // Optionally trigger logout
  }
}
