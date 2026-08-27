// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_nested_shell.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$userDependencyRouteData];

RouteBase get $userDependencyRouteData => ShellRouteData.$route(
  factory: $UserDependencyRouteDataExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/user-profile',
      hasOverriddenOnExit: false,
      factory: $UserProfileRoute._fromState,
    ),
  ],
);

extension $UserDependencyRouteDataExtension on UserDependencyRouteData {
  static UserDependencyRouteData _fromState(GoRouterState state) =>
      UserDependencyRouteData();
}

mixin $UserProfileRoute on GoRouteData {
  static UserProfileRoute _fromState(GoRouterState state) =>
      const UserProfileRoute();

  @override
  String get location => GoRouteData.$location('/user-profile');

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
