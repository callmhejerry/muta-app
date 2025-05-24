import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

class LoggingInterceptor extends Interceptor {
  final Logger _log = Logger('API CLIENT');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      _log.info('URL - ${options.uri.path}');
      _log.info('HEADERS - ${options.headers}');
      _log.info(options.data);
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      final data = err.response?.data;
      final statusCode = err.response?.statusCode;
      _log.info("STATUS CODE - $statusCode");
      _log.info('DATA - $data', err);
    }
    super.onError(err, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      final data = response.data;
      _log.info("DATA - $data");
    }
    super.onResponse(response, handler);
  }
}
