import 'dart:io';

import 'package:dio/dio.dart';

abstract class ApiExceptions implements Exception {
  final String message;
  final int? statusCode;

  ApiExceptions(this.message, {this.statusCode});

  @override
  String toString() {
    return 'ApiException: $message';
  }

  static ApiExceptions fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NoInternetException('Connection timed out, please try again');
      case DioExceptionType.receiveTimeout:
        return NoInternetException('Receive timed out, please try again');
      case DioExceptionType.sendTimeout:
        return NoInternetException('Send timed out, please try again');
      case DioExceptionType.badResponse:
        if (error.response != null) {
          var errorMessage =
              error.response!.data['data']['error'] ?? 'An error occurred';
          errorMessage =
              errorMessage is String
                  ? errorMessage
                  : 'An unexpected error occurred';
          final statusCode = error.response!.statusCode;
          if (statusCode == 500) {
            return ServerException(
              'Server error, please try again later',
              statusCode: statusCode,
            );
          }
          return BadResponseException(errorMessage, statusCode: statusCode);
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
        return UnknownException('Unknown error occurred: ${error.toString()}');
      default:
        return UnknownException(
          'An unknown error occurred: ${error.toString()}',
        );
    }
  }
}

class NoInternetException extends ApiExceptions {
  NoInternetException(super.message, {super.statusCode});
}

class ServerException extends ApiExceptions {
  ServerException(super.message, {super.statusCode});
}

class UnauthorizedException extends ApiExceptions {
  UnauthorizedException(super.message, {super.statusCode});
}

class UnknownException extends ApiExceptions {
  UnknownException(super.message, {super.statusCode});
}

class BadResponseException extends ApiExceptions {
  BadResponseException(super.message, {super.statusCode});
}
