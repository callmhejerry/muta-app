// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $gettingThingsReadyRoute,
  $gettingStartedRoute,
  $onboardingRoute,
  $profileImageRoute,
];

RouteBase get $gettingThingsReadyRoute => GoRouteData.$route(
  path: '/getting-things-ready',
  hasOverriddenOnExit: false,
  factory: $GettingThingsReadyRoute._fromState,
);

mixin $GettingThingsReadyRoute on GoRouteData {
  static GettingThingsReadyRoute _fromState(GoRouterState state) =>
      const GettingThingsReadyRoute();

  @override
  String get location => GoRouteData.$location('/getting-things-ready');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $gettingStartedRoute => GoRouteData.$route(
  path: '/getting-started',
  hasOverriddenOnExit: false,
  factory: $GettingStartedRoute._fromState,
);

mixin $GettingStartedRoute on GoRouteData {
  static GettingStartedRoute _fromState(GoRouterState state) =>
      const GettingStartedRoute();

  @override
  String get location => GoRouteData.$location('/getting-started');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding',
  hasOverriddenOnExit: false,
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) =>
      const OnboardingRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileImageRoute => GoRouteData.$route(
  path: '/profile-image',
  hasOverriddenOnExit: false,
  factory: $ProfileImageRoute._fromState,
);

mixin $ProfileImageRoute on GoRouteData {
  static ProfileImageRoute _fromState(GoRouterState state) =>
      ProfileImageRoute(firstName: state.uri.queryParameters['first-name']);

  ProfileImageRoute get _self => this as ProfileImageRoute;

  @override
  String get location => GoRouteData.$location(
    '/profile-image',
    queryParams: {if (_self.firstName != null) 'first-name': _self.firstName},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
