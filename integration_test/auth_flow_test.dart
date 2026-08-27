import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:muta_app/muta.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:muta_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mocktail/mocktail.dart';
import '../test/helpers/test_locator.dart';
import '../test/helpers/mock_setup.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';

void main() {
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized();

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

  group('Auth & Navigation Flow Tests', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      setupTestLocator();
      setupDefaultMocks();
      OnboardingViewModel.isFirstTimeUser =
          false; // Bypass onboarding for standard tests
    });

    tearDown(() {
      testSl.reset();
    });

    testWidgets('Unauthenticated user is redirected to Welcome screen', (
      WidgetTester tester,
    ) async {
      final authRepo = testSl<IAuthRepository>();
      when(
        () => authRepo.onStateChanged,
      ).thenAnswer((_) => Stream.value((AuthState.unauthenticated, null)));
      when(() => authRepo.loadAuthKey()).thenAnswer((_) async => null);
      when(() => authRepo.getUser()).thenAnswer((_) async => null);

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 3));

      expect(
        find.text('Login'),
        findsWidgets,
      ); // Likely exists on Welcome Route
      expect(
        find.text('Sign Up'),
        findsWidgets,
      ); // Likely exists on Welcome Route
    });

    testWidgets('Authenticated standard user is redirected to User Home', (
      WidgetTester tester,
    ) async {
      final authRepo = testSl<IAuthRepository>();
      when(() => authRepo.onStateChanged).thenAnswer(
        (_) => Stream.value((AuthState.authenticated, 'valid_token')),
      );
      when(() => authRepo.loadAuthKey()).thenAnswer((_) async => 'valid_token');
      when(() => authRepo.getUser()).thenAnswer((_) async => '1');

      AppConfig.userType = UserType.user;

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Standard user should see the Diet tab in bottom nav
      expect(find.text('Diet'), findsWidgets);
      // Wait, is "Home" tab labelled "Home"?
      // We will look for some specific elements in Home Route.
      // E.g. bottom nav items: Home, Diet, Workout, Profile
      expect(find.byIcon(Icons.home), findsWidgets);
    });

    testWidgets('Authenticated coach is redirected to Coach Overview', (
      WidgetTester tester,
    ) async {
      final authRepo = testSl<IAuthRepository>();
      when(() => authRepo.onStateChanged).thenAnswer(
        (_) => Stream.value((AuthState.authenticated, 'valid_coach_token')),
      );
      when(() => authRepo.loadAuthKey()).thenAnswer((_) async => 'valid_coach_token');
      when(() => authRepo.getUser()).thenAnswer((_) async => '2');

      AppConfig.userType = UserType.coach;

      // Mock user entity to be a coach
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

      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Coach should see Overview, Chats, Calls
      expect(find.text('Overview'), findsWidgets);
    });
  });
}
