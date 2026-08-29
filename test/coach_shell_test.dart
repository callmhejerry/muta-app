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
import '../test/helpers/mock_hydrated_storage.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

import 'package:muta_app/coach_app/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/shared_features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/shared_features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/shared_features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/shared_features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import 'dart:io';

void main() {
  setUpAll(() {
    HttpOverrides.global = null;
    setupMockHydratedStorage();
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

  group('Coach Shell Flow Tests', () {
    setUpAll(() {
      SharedPreferences.setMockInitialValues({});
    });

    setUp(() {
      setupTestLocator();
      setupDefaultMocks();
      OnboardingViewModel.isFirstTimeUser = false;

      final authRepo = testSl<IAuthRepository>();
      when(() => authRepo.onStateChanged).thenAnswer(
        (_) => Stream.value((AuthState.authenticated, 'valid_coach_token')),
      );
      when(
        () => authRepo.loadAuthKey(),
      ).thenAnswer((_) async => 'valid_coach_token');
      when(
        () => authRepo.getUser(),
      ).thenAnswer((_) async => 'valid_coach_token');

      AppConfig.userType = UserType.coach;

      final userRepo = testSl<IUserRepository>();
      final coachUser = UserEntity.fromJson({
        'id': '2',
        'firstName': 'Coach',
        'lastName': 'Bob',
        'email': 'coach@test.com',
        'phoneNumber': '1234567890',
        'isVerified': true,
        'isRegistrationComplete': true,
        'userType': 'coach',
        'profileEntity': {
          'runtimeType': 'coachProfile',
          'gender': 'male',
          'yearsOfExperience': '5',
          'location': 'New York',
          'specialty': ['Weightlifting'],
        },
      });
      when(() => userRepo.user).thenReturn(coachUser);
      when(
        () => userRepo.getAccount(forceRefresh: any(named: 'forceRefresh')),
      ).thenAnswer((_) async => coachUser);
      when(
        () => userRepo.userStream,
      ).thenAnswer((_) => Stream.value(coachUser));
    });

    tearDown(() {
      testSl.reset();
      AppRouter.resetForTest();
    });

    testWidgets('Coach navigates through bottom navigation tabs', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestApp());
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }

      // Should be on Coach Overview by default
      expect(find.byType(CoachOverviewScreen), findsWidgets);

      // Verify bottom navigation bar is present
      expect(find.byType(BottomNavigationBar), findsOneWidget);

      // Tap Chats tab (index 1)
      await tester.tap(find.text('Chats').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(find.byType(ChatListScreen), findsWidgets);

      // Tap Calls tab (index 2)
      await tester.tap(find.text('Calls').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }

      expect(find.byType(CallHistoryScreen), findsWidgets);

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

      // Tap Profile tab (index 5)
      await tester.tap(find.text('Profile').last);
      for (int i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 500));
      }

      expect(find.byType(CoachUserProfileScreen), findsWidgets);
    });
  });
}
