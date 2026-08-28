import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/muta.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/app_config.dart';
import '../helpers/test_locator.dart';
import '../helpers/mock_setup.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('flutter_callkit_incoming_events'),
          (MethodCall methodCall) async {
            return null;
          },
        );

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.fluttercommunity.plus/connectivity_status'),
          (MethodCall methodCall) async {
            if (methodCall.method == 'listen') {
              return null; // Or appropriate stream initialization
            }
            return null;
          },
        );
    setupTestLocator();
    setupDefaultMocks();
    SharedPreferences.setMockInitialValues({});
    await AppConfig.getUserType();
  });

  Widget createTestApp() {
    return BlocProvider(
      create: (context) => AuthBloc(
        getAuthStreamUseCase: testSl(),
        getUserAuthUseCase: testSl(),
        logoutUseCase: testSl(),
      ),
      child: const MutaApp(),
    );
  }

  testWidgets('App Boots up and shows Home Screen correctly', (
    WidgetTester tester,
  ) async {
    // Provide a consistent size for golden tests
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3.0;

    await tester.pumpWidget(createTestApp());
    // Wait for splash, login, and home screen animations
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await expectLater(
      find.byType(MutaApp),
      matchesGoldenFile('goldens/home_screen.png'),
    );
  });
}
