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
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/shared_features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/shared_features/muta_store/presentation/screen/muta_store_screen.dart';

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

  group('Standard User Shell Flow Tests', () {
    setUpAll(() {
      SharedPreferences.setMockInitialValues({});
    });

    setUp(() {
      setupTestLocator();
      setupDefaultMocks();
      OnboardingViewModel.isFirstTimeUser = false;

      final authRepo = testSl<IAuthRepository>();
      when(() => authRepo.onStateChanged).thenAnswer(
        (_) => Stream.value((AuthState.authenticated, 'valid_token')),
      );
      when(() => authRepo.loadAuthKey()).thenAnswer((_) async => 'valid_token');
      when(() => authRepo.getUser()).thenAnswer((_) async => 'valid_token');

      AppConfig.userType = UserType.user;
    });

    tearDown(() {
      testSl.reset();
      AppRouter.resetForTest();
    });

    testWidgets('User navigates through bottom navigation tabs', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestApp());
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }

      // Should be on Home by default
      expect(find.byType(HomeScreen), findsWidgets);

      // Verify bottom navigation bar is present
      expect(find.byType(BottomNavigationBar), findsOneWidget);

      // Tap Diet tab (index 1)
      await tester.tap(find.text('Diet').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(find.byType(DietScreen), findsWidgets);

      // Tap Plans tab (index 2)
      await tester.tap(find.text('Plans').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(find.byType(WorkoutPlansScreen), findsWidgets);

      // Tap Forum tab (index 3)
      await tester.tap(find.text('Forum').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(find.byType(ForumScreen), findsWidgets);

      // Tap Store tab (index 4)
      await tester.tap(find.text('Store').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(find.byType(MutaStoreScreen), findsWidgets);
    });
  });
}
