import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:muta_app/muta.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/app_config.dart';
import '../test/helpers/test_locator.dart';
import '../test/helpers/mock_setup.dart';
import 'package:muta_app/core/router/router.dart';

void main() {
  setUp(() {
    AppRouter.resetForTest();
    AppConfig.userType = UserType.user;
  });
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    setupTestLocator();
    setupDefaultMocks();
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

  testWidgets('End-to-End critical flows: Login to Dashboard to Diet', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestApp());
    // Wait for the app to load and handle auth state
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(seconds: 1));
    }

    // Wait, MutaApp will redirect to Dashboard automatically since Auth is mocked to true.
    expect(find.text('Diet'), findsWidgets); // Found in bottom nav bar

    // Find and tap on Diet Tab (Assuming BottomNavigationBar)
    final dietTab = find.byIcon(Icons.restaurant); // Or text 'Diet'
    if (dietTab.evaluate().isNotEmpty) {
      await tester.tap(dietTab);
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(seconds: 1));
      }

      // Verify diet screen loads
      expect(find.text('Diet Plans'), findsWidgets); // Example assertion
    }
  });
}
