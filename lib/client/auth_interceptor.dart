import 'dart:async';

import 'package:dio/dio.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/router/router.dart';

import 'package:muta_app/features/authentication/presentation/auth_routes.dart';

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

  void _clearSession() {
    showErrorMessage(
      'Please log in again',
      title: 'Session Expired',
      error: '',
      stackTrace: null,
    );
    authKeyManager.clearAuthKey(); // or only delete tokens
    const WelcomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);

    // Optionally trigger logout
  }
}
