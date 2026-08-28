import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/shared_features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/getting_things_ready_screen.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:muta_app/shared_features/onboarding/presentation/screens/profile_image_screen.dart';
import 'package:muta_app/locator.dart';

part 'onboarding_routes.g.dart';

@TypedGoRoute<GettingThingsReadyRoute>(path: '/getting-things-ready')
class GettingThingsReadyRoute extends GoRouteData
    with $GettingThingsReadyRoute {
  const GettingThingsReadyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return GettingThingsReadyScreen();
  }
}

@TypedGoRoute<GettingStartedRoute>(path: '/getting-started')
class GettingStartedRoute extends GoRouteData with $GettingStartedRoute {
  const GettingStartedRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => OnboardingBloc(userRepository: sl()),
      child: GettingStartedScreen(),
    );
  }
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  const OnboardingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return OnboardingScreen();
  }
}

@TypedGoRoute<ProfileImageRoute>(path: '/profile-image')
class ProfileImageRoute extends GoRouteData with $ProfileImageRoute {
  const ProfileImageRoute({this.firstName});

  final String? firstName;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfileImageScreen(firstName: firstName ?? '');
  }
}

List<RouteBase> get onboardingRoutes => $appRoutes;
