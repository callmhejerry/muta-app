// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRoute,
  $redeemSubscriptionRoute,
  $viewRedeemCodeRoute,
  $viewWorkoutPlansRoute,
  $viewAllDietRoute,
  $viewRecommendedDietplanRoute,
  $viewRecommededWorkoutPlanRoute,
  $workoutCategoryRoute,
  $dietCategoryRoute,
  $workoutDetailsRoute,
  $dietDetailsRoute,
  $dailyChallengeRoute,
  $weeklyChallengeRoute,
  $notificationRoute,
  $coachProfileRootRoute,
  $chatListRootRoute,
  $chatRootRoute,
  $voiceCallRoute,
  $videoCallRoute,
  $callHistoryRootRoute,
];

RouteBase get $splashRoute => GoRouteData.$route(
  path: '/splash',
  hasOverriddenOnExit: false,
  factory: $SplashRoute._fromState,
);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/splash');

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

RouteBase get $redeemSubscriptionRoute => GoRouteData.$route(
  path: '/redeem-code',
  hasOverriddenOnExit: false,
  factory: $RedeemSubscriptionRoute._fromState,
);

mixin $RedeemSubscriptionRoute on GoRouteData {
  static RedeemSubscriptionRoute _fromState(GoRouterState state) =>
      const RedeemSubscriptionRoute();

  @override
  String get location => GoRouteData.$location('/redeem-code');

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

RouteBase get $viewRedeemCodeRoute => GoRouteData.$route(
  path: '/view-redeem-code-screen',
  hasOverriddenOnExit: false,
  factory: $ViewRedeemCodeRoute._fromState,
);

mixin $ViewRedeemCodeRoute on GoRouteData {
  static ViewRedeemCodeRoute _fromState(GoRouterState state) =>
      ViewRedeemCodeRoute(
        paystackReferenceCode:
            state.uri.queryParameters['paystack-reference-code'],
      );

  ViewRedeemCodeRoute get _self => this as ViewRedeemCodeRoute;

  @override
  String get location => GoRouteData.$location(
    '/view-redeem-code-screen',
    queryParams: {
      if (_self.paystackReferenceCode != null)
        'paystack-reference-code': _self.paystackReferenceCode,
    },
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

RouteBase get $viewWorkoutPlansRoute => GoRouteData.$route(
  path: '/view-workout-plan',
  hasOverriddenOnExit: false,
  factory: $ViewWorkoutPlansRoute._fromState,
);

mixin $ViewWorkoutPlansRoute on GoRouteData {
  static ViewWorkoutPlansRoute _fromState(GoRouterState state) =>
      const ViewWorkoutPlansRoute();

  @override
  String get location => GoRouteData.$location('/view-workout-plan');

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

RouteBase get $viewAllDietRoute => GoRouteData.$route(
  path: '/all-diet',
  hasOverriddenOnExit: false,
  factory: $ViewAllDietRoute._fromState,
);

mixin $ViewAllDietRoute on GoRouteData {
  static ViewAllDietRoute _fromState(GoRouterState state) =>
      const ViewAllDietRoute();

  @override
  String get location => GoRouteData.$location('/all-diet');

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

RouteBase get $viewRecommendedDietplanRoute => GoRouteData.$route(
  path: '/view-recommended-dietplan',
  hasOverriddenOnExit: false,
  factory: $ViewRecommendedDietplanRoute._fromState,
);

mixin $ViewRecommendedDietplanRoute on GoRouteData {
  static ViewRecommendedDietplanRoute _fromState(GoRouterState state) =>
      ViewRecommendedDietplanRoute(
        coachImage: state.uri.queryParameters['coach-image'],
        coachName: state.uri.queryParameters['coach-name']!,
        isVerified: _$boolConverter(state.uri.queryParameters['is-verified']!),
        coachId: state.uri.queryParameters['coach-id']!,
      );

  ViewRecommendedDietplanRoute get _self =>
      this as ViewRecommendedDietplanRoute;

  @override
  String get location => GoRouteData.$location(
    '/view-recommended-dietplan',
    queryParams: {
      if (_self.coachImage != null) 'coach-image': _self.coachImage,
      'coach-name': _self.coachName,
      'is-verified': _self.isVerified.toString(),
      'coach-id': _self.coachId,
    },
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

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

RouteBase get $viewRecommededWorkoutPlanRoute => GoRouteData.$route(
  path: '/view-recommended-workoutplan',
  hasOverriddenOnExit: false,
  factory: $ViewRecommededWorkoutPlanRoute._fromState,
);

mixin $ViewRecommededWorkoutPlanRoute on GoRouteData {
  static ViewRecommededWorkoutPlanRoute _fromState(GoRouterState state) =>
      ViewRecommededWorkoutPlanRoute(
        coachImage: state.uri.queryParameters['coach-image'],
        coachName: state.uri.queryParameters['coach-name']!,
        isVerified: _$boolConverter(state.uri.queryParameters['is-verified']!),
        coachId: state.uri.queryParameters['coach-id']!,
      );

  ViewRecommededWorkoutPlanRoute get _self =>
      this as ViewRecommededWorkoutPlanRoute;

  @override
  String get location => GoRouteData.$location(
    '/view-recommended-workoutplan',
    queryParams: {
      if (_self.coachImage != null) 'coach-image': _self.coachImage,
      'coach-name': _self.coachName,
      'is-verified': _self.isVerified.toString(),
      'coach-id': _self.coachId,
    },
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

RouteBase get $workoutCategoryRoute => GoRouteData.$route(
  path: '/workout-category',
  hasOverriddenOnExit: false,
  factory: $WorkoutCategoryRoute._fromState,
);

mixin $WorkoutCategoryRoute on GoRouteData {
  static WorkoutCategoryRoute _fromState(GoRouterState state) =>
      WorkoutCategoryRoute(
        categoryName: state.uri.queryParameters['category-name']!,
        categoryId: state.uri.queryParameters['category-id']!,
      );

  WorkoutCategoryRoute get _self => this as WorkoutCategoryRoute;

  @override
  String get location => GoRouteData.$location(
    '/workout-category',
    queryParams: {
      'category-name': _self.categoryName,
      'category-id': _self.categoryId,
    },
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

RouteBase get $dietCategoryRoute => GoRouteData.$route(
  path: '/diet-category',
  hasOverriddenOnExit: false,
  factory: $DietCategoryRoute._fromState,
);

mixin $DietCategoryRoute on GoRouteData {
  static DietCategoryRoute _fromState(GoRouterState state) => DietCategoryRoute(
    categoryName: state.uri.queryParameters['category-name']!,
    categoryId: state.uri.queryParameters['category-id']!,
  );

  DietCategoryRoute get _self => this as DietCategoryRoute;

  @override
  String get location => GoRouteData.$location(
    '/diet-category',
    queryParams: {
      'category-name': _self.categoryName,
      'category-id': _self.categoryId,
    },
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

RouteBase get $workoutDetailsRoute => GoRouteData.$route(
  path: '/workout-details',
  hasOverriddenOnExit: false,
  factory: $WorkoutDetailsRoute._fromState,
);

mixin $WorkoutDetailsRoute on GoRouteData {
  static WorkoutDetailsRoute _fromState(GoRouterState state) =>
      WorkoutDetailsRoute($extra: state.extra as WorkoutPlanEntity?);

  WorkoutDetailsRoute get _self => this as WorkoutDetailsRoute;

  @override
  String get location => GoRouteData.$location('/workout-details');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $dietDetailsRoute => GoRouteData.$route(
  path: '/diet-details',
  hasOverriddenOnExit: false,
  factory: $DietDetailsRoute._fromState,
);

mixin $DietDetailsRoute on GoRouteData {
  static DietDetailsRoute _fromState(GoRouterState state) =>
      DietDetailsRoute($extra: state.extra as DietPlanEntity?);

  DietDetailsRoute get _self => this as DietDetailsRoute;

  @override
  String get location => GoRouteData.$location('/diet-details');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $dailyChallengeRoute => GoRouteData.$route(
  path: '/daily-challenge',
  hasOverriddenOnExit: false,
  factory: $DailyChallengeRoute._fromState,
);

mixin $DailyChallengeRoute on GoRouteData {
  static DailyChallengeRoute _fromState(GoRouterState state) =>
      const DailyChallengeRoute();

  @override
  String get location => GoRouteData.$location('/daily-challenge');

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

RouteBase get $weeklyChallengeRoute => GoRouteData.$route(
  path: '/weekly-challenge',
  hasOverriddenOnExit: false,
  factory: $WeeklyChallengeRoute._fromState,
);

mixin $WeeklyChallengeRoute on GoRouteData {
  static WeeklyChallengeRoute _fromState(GoRouterState state) =>
      const WeeklyChallengeRoute();

  @override
  String get location => GoRouteData.$location('/weekly-challenge');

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

RouteBase get $notificationRoute => GoRouteData.$route(
  path: '/notification',
  hasOverriddenOnExit: false,
  factory: $NotificationRoute._fromState,
);

mixin $NotificationRoute on GoRouteData {
  static NotificationRoute _fromState(GoRouterState state) =>
      const NotificationRoute();

  @override
  String get location => GoRouteData.$location('/notification');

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

RouteBase get $coachProfileRootRoute => GoRouteData.$route(
  path: '/coach-profile',
  hasOverriddenOnExit: false,
  factory: $CoachProfileRootRoute._fromState,
);

mixin $CoachProfileRootRoute on GoRouteData {
  static CoachProfileRootRoute _fromState(GoRouterState state) =>
      CoachProfileRootRoute($extra: state.extra as Map<String, dynamic>?);

  CoachProfileRootRoute get _self => this as CoachProfileRootRoute;

  @override
  String get location => GoRouteData.$location('/coach-profile');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $chatListRootRoute => GoRouteData.$route(
  path: '/chat-list',
  hasOverriddenOnExit: false,
  factory: $ChatListRootRoute._fromState,
);

mixin $ChatListRootRoute on GoRouteData {
  static ChatListRootRoute _fromState(GoRouterState state) =>
      const ChatListRootRoute();

  @override
  String get location => GoRouteData.$location('/chat-list');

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

RouteBase get $chatRootRoute => GoRouteData.$route(
  path: '/chat',
  hasOverriddenOnExit: false,
  factory: $ChatRootRoute._fromState,
);

mixin $ChatRootRoute on GoRouteData {
  static ChatRootRoute _fromState(GoRouterState state) =>
      ChatRootRoute(chatId: state.uri.queryParameters['chat-id']!);

  ChatRootRoute get _self => this as ChatRootRoute;

  @override
  String get location =>
      GoRouteData.$location('/chat', queryParams: {'chat-id': _self.chatId});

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

RouteBase get $voiceCallRoute => GoRouteData.$route(
  path: '/voice-call',
  hasOverriddenOnExit: false,
  factory: $VoiceCallRoute._fromState,
);

mixin $VoiceCallRoute on GoRouteData {
  static VoiceCallRoute _fromState(GoRouterState state) =>
      const VoiceCallRoute();

  @override
  String get location => GoRouteData.$location('/voice-call');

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

RouteBase get $videoCallRoute => GoRouteData.$route(
  path: '/video-call',
  hasOverriddenOnExit: false,
  factory: $VideoCallRoute._fromState,
);

mixin $VideoCallRoute on GoRouteData {
  static VideoCallRoute _fromState(GoRouterState state) =>
      const VideoCallRoute();

  @override
  String get location => GoRouteData.$location('/video-call');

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

RouteBase get $callHistoryRootRoute => GoRouteData.$route(
  path: '/call-history',
  hasOverriddenOnExit: false,
  factory: $CallHistoryRootRoute._fromState,
);

mixin $CallHistoryRootRoute on GoRouteData {
  static CallHistoryRootRoute _fromState(GoRouterState state) =>
      const CallHistoryRootRoute();

  @override
  String get location => GoRouteData.$location('/call-history');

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
