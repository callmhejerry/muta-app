import 'dart:io';

import 'package:dio/dio.dart';

abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, {this.statusCode});

  @override
  String toString() {
    return message;
  }

  static AppException fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NoInternetException('Connection timed out, please try again');
      case DioExceptionType.receiveTimeout:
        return NoInternetException('Receive timed out, please try again');
      case DioExceptionType.sendTimeout:
        return NoInternetException('Send timed out, please try again');
      case DioExceptionType.badResponse:
        if (error.response != null) {
          String errorMessage = "An error occured";
          Map<String, dynamic>? errorData;

          if (error.response?.data is Map) {
            final response = error.response!.data as Map<String, dynamic>;
            if (response.containsKey('message')) {
              errorMessage = response['message'];
            } else if (response.containsKey('data')) {
              final data = response['data'];
              if (data is Map && data.containsKey('error')) {
                errorMessage = data['error'].toString();
                errorData = Map<String, dynamic>.from(data);
              }
            }
          } else if (error.response?.data is String) {
            errorMessage = error.response?.data;
          }

          final statusCode = error.response!.statusCode;
          if (statusCode == 500) {
            return ServerException(
              'Server error, please try again later',
              statusCode: statusCode,
            );
          }
          return BadResponseException(
            errorMessage,
            statusCode: statusCode,
            data: errorData,
          );
        }
        return UnknownException('Unknown error occurred: ${error.toString()}');
      case DioExceptionType.cancel:
        return UnknownException('Request was cancelled');
      case DioExceptionType.connectionError:
        return NoInternetException(
          'No internet connection, please check your settings',
        );
      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return NoInternetException(
            'No internet connection, please check your settings',
          );
        }
        return UnknownException('Unknown error occurred: ${error.message}');
      default:
        return UnknownException('An unknown error occurred: ${error.message}');
    }
  }
}

class NoInternetException extends AppException {
  NoInternetException(super.message, {super.statusCode});
}

class ServerException extends AppException {
  ServerException(super.message, {super.statusCode});
}

class UnauthorizedException extends AppException {
  UnauthorizedException(super.message, {super.statusCode});
}

class UnknownException extends AppException {
  UnknownException(super.message, {super.statusCode});
}

class BadResponseException extends AppException {
  /// The `data` object of a failed API response, e.g. `{error, code, ...}`.
  final Map<String, dynamic>? data;

  /// Machine readable error code sent by the API (e.g. ACTIVE_SUBSCRIPTION_EXISTS).
  String? get code => data?['code']?.toString();

  BadResponseException(super.message, {super.statusCode, this.data});
}
