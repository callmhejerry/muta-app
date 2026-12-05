import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/shared_features/shared/service/step_counter_service.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/steps_card.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  testWidgets('offers a retry when Android has a pending permission request', (
    tester,
  ) async {
    const channel = MethodChannel('flutter.baseflow.com/permissions/methods');
    final messenger = tester.binding.defaultBinaryMessenger;
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    final service = StepCounterService(isAndroid: true);
    var requests = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'checkPermissionStatus':
          return PermissionStatus.denied.index;
        case 'requestPermissions':
          requests++;
          if (requests == 1) {
            throw PlatformException(
              code: 'PermissionHandler.PermissionManager',
              message: 'A request for permissions is already running',
            );
          }
          return {
            Permission.activityRecognition.value: PermissionStatus.denied.index,
          };
        default:
          fail('Unexpected permission call ${call.method}');
      }
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: StepsCard(service: service)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Retry'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(requests, 2);
    expect(find.text('Enable'), findsOneWidget);
  });
}
