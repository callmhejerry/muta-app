import 'package:logger/logger.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'dart:io' as io;

class AppLogger {
  // 1. Configure the logger appearance
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // Number of method calls to be displayed
      errorMethodCount: 8, // Number of method calls if stacktrace is provided
      lineLength: 120, // Width of the output
      colors: io.stdout.supportsAnsiEscapes, // Colorful log messages
      printEmojis: true, // Print an emoji for each log type
      dateTimeFormat: DateTimeFormat
          .dateAndTime, // Should each log print contain a timestamp
    ),
  );

  // Static methods for easy access across the app
  static void d(dynamic message) => _logger.d(message); // Debug
  static void i(dynamic message) => _logger.i(message); // Info
  static void w(dynamic message) => _logger.w(message); // Warning
  static void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    Sentry.captureException(
      error ?? message,
      stackTrace: stackTrace,
      message: message != null ? SentryMessage(message) : null,
    );
  }
}
