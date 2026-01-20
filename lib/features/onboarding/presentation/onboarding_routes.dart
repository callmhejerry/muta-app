import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/profile_image_screen.dart';
import 'package:muta_app/locator.dart';

abstract class OnboardingRoutes {
  static final routes = [
    GoRoute(
      path: GettingThingsReadyScreen.path,
      name: GettingThingsReadyScreen.name,
      builder: (context, state) {
        return GettingThingsReadyScreen();
      },
    ),
    GoRoute(
      path: GettingStartedScreen.path,
      name: GettingStartedScreen.name,
      builder: (context, state) {
        return BlocProvider(
          create: (context) => OnboardingBloc(userRepository: sl()),
          child: GettingStartedScreen(),
        );
      },
    ),
    GoRoute(
      path: OnboardingScreen.path,
      name: OnboardingScreen.name,
      builder: (context, state) {
        return OnboardingScreen();
      },
    ),
    GoRoute(
      path: ProfileImageScreen.path,
      name: ProfileImageScreen.name,
      builder: (context, state) {
        final queryParam = state.uri.queryParameters;
        final firstName = queryParam['firstName'];
        return ProfileImageScreen(firstName: firstName ?? '');
      },
    ),
  ];
}
