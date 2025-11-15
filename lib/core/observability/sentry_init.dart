import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'app_logger.dart';

Future<void> initSentry(SentryFlutterOptions options) async {
  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
  final sentryDsn = await _getSentryDsn();

  if (sentryDsn == null) {
    return;
  }

  options.dsn = sentryDsn;
  options.tracesSampleRate = _getTracesSampleRate(flavor);
  options.environment = flavor;
  options.enableLogs = flavor == "prod";

  options.beforeSend = (SentryEvent event, Hint? hint) async {
    if (event.request?.data != null) {
      event.request = SentryRequest(
        data: _maskData(event.request!.data),
        apiTarget: event.request!.apiTarget,
        cookies: event.request!.cookies,
        headers: event.request!.headers,
        url: event.request!.url,
      );
    }
    return event;
  };

  // Set global meta
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  String version = packageInfo.version;
  String buildNumber = packageInfo.buildNumber;
  AppLogger.globalMeta['flavor'] = flavor;
  AppLogger.globalMeta['version'] = version;
  AppLogger.globalMeta['build_number'] = buildNumber;
}

Future<String?> _getSentryDsn() async {
  try {
    final sentryDsn = String.fromEnvironment("SENTRY_DSN");
    return sentryDsn;
  } catch (e) {
    if (kDebugMode) {
      print('Error loading SENTRY_DSN from env: $e');
    }
    return null;
  }
}

double _getTracesSampleRate(String flavor) {
  switch (flavor) {
    case 'prod':
      return 0.05;
    case 'stag':
      return 0.2;
    default:
      return 0.0;
  }
}

dynamic _maskData(dynamic data) {
  if (data is Map) {
    final maskedData = <String, dynamic>{};
    data.forEach((key, value) {
      if (value is String &&
          (_isSensitive(key as String) || _isSensitive(value))) {
        maskedData[key] = '***';
      } else {
        maskedData[key] = _maskData(value);
      }
    });
    return maskedData;
  } else if (data is List) {
    return data.map(_maskData).toList();
  }
  return data;
}

bool _isSensitive(String text) {
  final lowercasedText = text.toLowerCase();
  return lowercasedText.contains('email') ||
      lowercasedText.contains('phone') ||
      lowercasedText.contains('password') ||
      lowercasedText.contains('token') ||
      lowercasedText.contains('ssn') ||
      lowercasedText.contains('card');
}
