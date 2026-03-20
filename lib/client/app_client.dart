import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:muta_app/client/api_exceptions.dart';
import 'package:muta_app/client/auth_interceptor.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/locator.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class AppClient {
  late final Dio _dio;

  AppClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "${AppConfig.baseUrl}/api",
        // baseUrl: 'https://muta-app-backend.onrender.com/api',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    _dio.interceptors.addAll([
      AuthInterceptor(_dio, sl<AuthKeyManager>()),
      PrettyDioLogger(
        enabled: kDebugMode,
        compact: true,
        error: true,
        maxWidth: 120,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
      ),
    ]);
  }

  Future<dynamic> get({
    required String path,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<dynamic> post({
    required String path,
    Object? data,
    Options? options,
    Map<String, dynamic>? queryParameters,
    void Function(int, int)? onSendProgress,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        options: options,
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
      );
      return response.data;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<dynamic> put({
    required String path,
    Map<String, dynamic>? data,
    Options? options,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        options: options,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<dynamic> delete({
    required String path,
    Map<String, dynamic>? data,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(path, data: data, options: options);
      return response.data;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<dynamic> patch({
    required String path,
    Map<String, dynamic>? data,
    Options? options,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        options: options,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }
}
