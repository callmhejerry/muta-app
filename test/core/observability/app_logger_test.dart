
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/core/observability/app_logger.dart';

void main() {
  group('AppLogger', () {
    test('d logs debug message', () {
      AppLogger.d('debug message');
      // How to assert this?
    });

    test('i logs info message and breadcrumb', () {
      AppLogger.i('info message');
      // How to assert this?
    });

    test('w logs warning message and breadcrumb', () {
      AppLogger.w('warning message');
      // How to assert this?
    });

    test('e logs error message, exception and breadcrumb', () {
      AppLogger.e('error message', Exception('test exception'));
      // How to assert this?
    });

    test('globalMeta is added to logs', () {
      AppLogger.globalMeta['test_key'] = 'test_value';
      AppLogger.i('info message');
      // How to assert this?
    });
  });
}
