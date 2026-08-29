import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/muta.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mocktail/mocktail.dart';
import '../test/helpers/test_locator.dart';
import '../test/helpers/mock_setup.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:muta_app/user_app/features/home/presentation/screens/home_screen.dart';

void main() {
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

  testWidgets('Debug routing path', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    setupTestLocator();
    setupDefaultMocks();
    OnboardingViewModel.isFirstTimeUser = false;

    final authRepo = testSl<IAuthRepository>();
    when(
      () => authRepo.onStateChanged,
    ).thenAnswer((_) => Stream.value((AuthState.authenticated, 'valid_token')));
    when(() => authRepo.loadAuthKey()).thenAnswer((_) async => 'valid_token');
    when(() => authRepo.getUser()).thenAnswer((_) async => 'valid_token');

    AppConfig.userType = UserType.user;

    await tester.pumpWidget(createTestApp());
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }

    // Check current router location
    final router = AppRouter.router;
    final lastMatch = router.routerDelegate.currentConfiguration.last;
    final matchList = router.routerDelegate.currentConfiguration.matches;
    final path = matchList.last.matchedLocation;
    debugPrint('Current path: $path');

    if (find.byType(HomeScreen).evaluate().isEmpty) {
      debugPrint('HomeScreen NOT found. Dumping tree:');
      debugDumpApp();
    } else {
      debugPrint('HomeScreen FOUND');
    }

    testSl.reset();
  });
}
