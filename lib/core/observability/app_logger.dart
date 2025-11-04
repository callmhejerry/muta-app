import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class AppLogger {
  static const String _logKey = 'app_log';

  static Map<String, dynamic> globalMeta = {};

  static void d(String message, [Map<String, dynamic>? meta]) {
    _log('debug', message, meta);
  }

  static void i(String message, [Map<String, dynamic>? meta]) {
    _log('info', message, meta);
  }

  static void w(String message, [Map<String, dynamic>? meta]) {
    _log('warning', message, meta);
  }

  static void e(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? meta,
  ]) {
    _log('error', message, meta, error, stackTrace);
  }

  static void _log(
    String level,
    String message, [
    Map<String, dynamic>? meta,
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    if (kDebugMode) {
      log('[$level] [$_logKey] $message');
      if (meta != null) {
        log('  meta: $meta');
      }
      if (error != null) {
        log('  error: $error');
      }
      if (stackTrace != null) {
        log('  stackTrace: $stackTrace');
      }
    }

    final allMeta = {...globalMeta, ...?meta};

    Sentry.addBreadcrumb(
      Breadcrumb(
        message: message,
        level: _sentryLevelFromString(level),
        category: allMeta['log_key'] as String? ?? _logKey,
        data: allMeta,
      ),
    );

    if (error != null) {
      Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          scope.setTag('log_key', allMeta['log_key'] as String? ?? _logKey);
          allMeta.forEach((key, value) {
            scope.setContexts(key, value);
          });
        },
      );
    }
  }

  static SentryLevel _sentryLevelFromString(String level) {
    switch (level.toLowerCase()) {
      case 'debug':
        return SentryLevel.debug;
      case 'info':
        return SentryLevel.info;
      case 'warning':
        return SentryLevel.warning;
      case 'error':
        return SentryLevel.error;
      case 'fatal':
        return SentryLevel.fatal;
      default:
        return SentryLevel.info;
    }
  }
}
