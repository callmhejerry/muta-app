// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$userProfileRoute];

RouteBase get $userProfileRoute => GoRouteData.$route(
  path: '/user-profile',
  hasOverriddenOnExit: false,
  factory: $UserProfileRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'personal-overview',
      hasOverriddenOnExit: false,
      factory: $PersonalOverviewRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'account-setting',
      hasOverriddenOnExit: false,
      factory: $AccountSettingRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'phone-number-verification',
          hasOverriddenOnExit: false,
          factory: $PhoneNumberVerificationRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: 'analysis-screen',
      hasOverriddenOnExit: false,
      factory: $AnalysisRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'support',
      hasOverriddenOnExit: false,
      factory: $SupportRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'notfication-setting',
      hasOverriddenOnExit: false,
      factory: $NotificationSettingRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'security-screen',
      hasOverriddenOnExit: false,
      factory: $SecurityRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'change-password',
          hasOverriddenOnExit: false,
          factory: $ChangePasswordRoute._fromState,
        ),
      ],
    ),
  ],
);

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

mixin $PersonalOverviewRoute on GoRouteData {
  static PersonalOverviewRoute _fromState(GoRouterState state) =>
      const PersonalOverviewRoute();

  @override
  String get location =>
      GoRouteData.$location('/user-profile/personal-overview');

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

mixin $AccountSettingRoute on GoRouteData {
  static AccountSettingRoute _fromState(GoRouterState state) =>
      const AccountSettingRoute();

  @override
  String get location => GoRouteData.$location('/user-profile/account-setting');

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

mixin $PhoneNumberVerificationRoute on GoRouteData {
  static PhoneNumberVerificationRoute _fromState(GoRouterState state) =>
      const PhoneNumberVerificationRoute();

  @override
  String get location => GoRouteData.$location(
    '/user-profile/account-setting/phone-number-verification',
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

mixin $AnalysisRoute on GoRouteData {
  static AnalysisRoute _fromState(GoRouterState state) => const AnalysisRoute();

  @override
  String get location => GoRouteData.$location('/user-profile/analysis-screen');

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

mixin $SupportRoute on GoRouteData {
  static SupportRoute _fromState(GoRouterState state) => const SupportRoute();

  @override
  String get location => GoRouteData.$location('/user-profile/support');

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

mixin $NotificationSettingRoute on GoRouteData {
  static NotificationSettingRoute _fromState(GoRouterState state) =>
      const NotificationSettingRoute();

  @override
  String get location =>
      GoRouteData.$location('/user-profile/notfication-setting');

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

mixin $SecurityRoute on GoRouteData {
  static SecurityRoute _fromState(GoRouterState state) => const SecurityRoute();

  @override
  String get location => GoRouteData.$location('/user-profile/security-screen');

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

mixin $ChangePasswordRoute on GoRouteData {
  static ChangePasswordRoute _fromState(GoRouterState state) =>
      const ChangePasswordRoute();

  @override
  String get location =>
      GoRouteData.$location('/user-profile/security-screen/change-password');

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
