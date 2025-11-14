import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:uuid/uuid.dart';

import 'app_logger.dart';

class DioObservabilityInterceptor extends Interceptor {
  final String logKey;

  DioObservabilityInterceptor({this.logKey = 'api_call'});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestId = const Uuid().v4();
    options.headers['X-Request-Id'] = requestId;
    options.extra['start_time'] = DateTime.now().millisecondsSinceEpoch;
    options.extra['request_id'] = requestId;

    Sentry.addBreadcrumb(
      Breadcrumb(
        category: logKey,
        message: 'Request: \n${options.method} \n${options.path}',
        data: {
          'request_id': requestId,
          'method': options.method,
          'endpoint': options.path,
        },
        level: SentryLevel.info,
      ),
    );

    AppLogger.i('Request: \n${options.method} \n${options.path}', {
      'request_id': requestId,
      'method': options.method,
      'endpoint': options.path,
      'body': options.data,
      'query-param': options.uri.queryParameters,
      'headers': options.headers,
    });

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startTime = response.requestOptions.extra['start_time'] as int;
    final duration = DateTime.now().millisecondsSinceEpoch - startTime;
    final requestId = response.requestOptions.extra['request_id'] as String;

    final meta = {
      'log_key': logKey,
      'endpoint': response.requestOptions.path,
      'status': response.statusCode,
      'durationMs': duration,
      'requestId': requestId,
    };

    if (kDebugMode) {
      log("BODY: ${response.data}");
    }
    AppLogger.i(
      'Response: \n${response.requestOptions.method} \n${response.requestOptions.path}',
      meta,
    );

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final startTime = err.requestOptions.extra['start_time'] as int? ?? 0;
    final duration = DateTime.now().millisecondsSinceEpoch - startTime;
    final requestId =
        err.requestOptions.extra['request_id'] as String? ?? 'unknown';

    final meta = {
      'log_key': logKey,
      'endpoint': err.requestOptions.path,
      'status': err.response?.statusCode,
      'durationMs': duration,
      'requestId': requestId,
      'errorMessage': err.response?.data,
    };

    AppLogger.e(
      'Error: \n${err.requestOptions.method} \n${err.requestOptions.path}',
      err,
      err.stackTrace,
      meta,
    );

    super.onError(err, handler);
  }
}
