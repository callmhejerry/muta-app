import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/shared_features/shared/service/step_counter_service.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('flutter.baseflow.com/permissions/methods');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final activityPermission = Permission.activityRecognition.value;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('concurrent starts share one activity permission request', () async {
    final service = StepCounterService(isAndroid: true);
    final requestStarted = Completer<void>();
    final result = Completer<Map<int, int>>();
    var requests = 0;

    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'checkPermissionStatus':
          return PermissionStatus.denied.index;
        case 'requestPermissions':
          expect(call.arguments, [activityPermission]);
          requests++;
          if (!requestStarted.isCompleted) requestStarted.complete();
          return result.future;
        default:
          fail('Unexpected permission call ${call.method}');
      }
    });

    final first = service.start();
    await requestStarted.future;
    final second = service.start();
    result.complete({activityPermission: PermissionStatus.denied.index});
    await Future.wait([first, second]);

    expect(second, same(first));
    expect(requests, 1);
    expect(service.state.value, StepTrackingState.permissionDenied);
  });
}
