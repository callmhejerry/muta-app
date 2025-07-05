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
          final response = error.response!.data as Map<String, dynamic>;
          String errorMessage = "An error occured";
          if (response.containsKey('message')) {
            errorMessage = response['message'];
          } else if (response.containsKey('data')) {
            final data = response['data'];
            if (data is Map && data.containsKey('error')) {
              errorMessage = data['error'];
            }
          }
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
  BadResponseException(super.message, {super.statusCode});
}
