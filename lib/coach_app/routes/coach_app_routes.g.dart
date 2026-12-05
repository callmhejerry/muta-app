// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$coachAppRoute];

RouteBase get $coachAppRoute => ShellRouteData.$route(
  navigatorKey: CoachAppRoute.$navigatorKey,
  factory: $CoachAppRouteExtension._fromState,
  routes: [
    ShellRouteData.$route(
      navigatorKey: CoachShellRouteData.$navigatorKey,
      factory: $CoachShellRouteDataExtension._fromState,
      routes: [
        GoRouteData.$route(
          path: '/coach-overview',
          hasOverriddenOnExit: false,
          factory: $CoachOverviewRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'health-nugget',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CoachHealthNuggetScreenRoute.$parentNavigatorKey,
              factory: $CoachHealthNuggetScreenRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'create-guidance',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CreatePersonalisedGuidanceRoute.$parentNavigatorKey,
              factory: $CreatePersonalisedGuidanceRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'view-workout-plan',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ViewWorkoutPlansRoute.$parentNavigatorKey,
                  factory: $ViewWorkoutPlansRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'view-all-diet-plan',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ViewAllDietRoute.$parentNavigatorKey,
                  factory: $ViewAllDietRoute._fromState,
                ),
              ],
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/coach/muta-store',
          hasOverriddenOnExit: false,
          factory: $CoachMutaStoreRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'search-product',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachSearchProductRoute.$parentNavigatorKey,
              factory: $CoachSearchProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'product-categories',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CoachProductCategoriesRoute.$parentNavigatorKey,
              factory: $CoachProductCategoriesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'favorite-product',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachFavoriteProductRoute.$parentNavigatorKey,
              factory: $CoachFavoriteProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'product',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachProductRoute.$parentNavigatorKey,
              factory: $CoachProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'cart',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachCartRoute.$parentNavigatorKey,
              factory: $CoachCartRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'order-history',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachOrderHistoryRoute.$parentNavigatorKey,
              factory: $CoachOrderHistoryRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'payment-confirmed',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CoachPaymentConfirmedRoute.$parentNavigatorKey,
              factory: $CoachPaymentConfirmedRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'select-payment',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachSelectPaymentRoute.$parentNavigatorKey,
              factory: $CoachSelectPaymentRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/coach/chat',
          hasOverriddenOnExit: false,
          factory: $CoachChatListRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: ':chatId',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachChatRoute.$parentNavigatorKey,
              factory: $CoachChatRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'view-user',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey: ViewUserScreenRoute.$parentNavigatorKey,
                  factory: $ViewUserScreenRoute._fromState,
                  routes: [
                    GoRouteData.$route(
                      path: 'analytics',
                      hasOverriddenOnExit: false,
                      parentNavigatorKey:
                          ViewUserFitnessAnalysisRoute.$parentNavigatorKey,
                      factory: $ViewUserFitnessAnalysisRoute._fromState,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/coach/profile',
          hasOverriddenOnExit: false,
          factory: $CoachUserProfileRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'personal-overview',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CoachPersonalOverviewRoute.$parentNavigatorKey,
              factory: $CoachPersonalOverviewRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'account-setting',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachAccountSettingRoute.$parentNavigatorKey,
              factory: $CoachAccountSettingRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'phone-number-verification',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      CoachPhoneNumberVerificationRoute.$parentNavigatorKey,
                  factory: $CoachPhoneNumberVerificationRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'support',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachSupportRoute.$parentNavigatorKey,
              factory: $CoachSupportRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'security',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachSecurityRoute.$parentNavigatorKey,
              factory: $CoachSecurityRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'change-password',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      CoachChangePasswordRoute.$parentNavigatorKey,
                  factory: $CoachChangePasswordRoute._fromState,
                ),
              ],
            ),
            GoRouteData.$route(
              path: 'coach-verification-screen',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CoachVerificationRoute.$parentNavigatorKey,
              factory: $CoachVerificationRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/coach/forum',
          hasOverriddenOnExit: false,
          factory: $CoachForumRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'view-user',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  CoachForumViewUserProfileRoute.$parentNavigatorKey,
              factory: $CoachForumViewUserProfileRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/coach-call-history',
          hasOverriddenOnExit: false,
          factory: $CoachCallHistoryRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/coach/notification',
      hasOverriddenOnExit: false,
      factory: $CoachNotificationRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach/video-call',
      hasOverriddenOnExit: false,
      factory: $CoachVideoCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach/voice-call',
      hasOverriddenOnExit: false,
      factory: $CoachVoiceCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach/workout',
      hasOverriddenOnExit: false,
      factory: $CoachWorkoutRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'workout-details',
          hasOverriddenOnExit: false,
          factory: $CoachWorkoutDetailsRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'workout-category',
          hasOverriddenOnExit: false,
          factory: $CoachWorkoutCategoryRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/coach/diet',
      hasOverriddenOnExit: false,
      factory: $CoachDietRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'category/:categoryId',
          hasOverriddenOnExit: false,
          factory: $CoachDietCategoryScreenRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'diet-details',
          hasOverriddenOnExit: false,
          factory: $CoachDietDetailsRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $CoachAppRouteExtension on CoachAppRoute {
  static CoachAppRoute _fromState(GoRouterState state) => CoachAppRoute();
}

extension $CoachShellRouteDataExtension on CoachShellRouteData {
  static CoachShellRouteData _fromState(GoRouterState state) =>
      const CoachShellRouteData();
}

mixin $CoachOverviewRoute on GoRouteData {
  static CoachOverviewRoute _fromState(GoRouterState state) =>
      const CoachOverviewRoute();

  @override
  String get location => GoRouteData.$location('/coach-overview');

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

mixin $CoachHealthNuggetScreenRoute on GoRouteData {
  static CoachHealthNuggetScreenRoute _fromState(GoRouterState state) =>
      const CoachHealthNuggetScreenRoute();

  @override
  String get location => GoRouteData.$location('/coach-overview/health-nugget');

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

mixin $CreatePersonalisedGuidanceRoute on GoRouteData {
  static CreatePersonalisedGuidanceRoute _fromState(GoRouterState state) =>
      CreatePersonalisedGuidanceRoute($extra: state.extra as UserEntity);

  CreatePersonalisedGuidanceRoute get _self =>
      this as CreatePersonalisedGuidanceRoute;

  @override
  String get location =>
      GoRouteData.$location('/coach-overview/create-guidance');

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

mixin $ViewWorkoutPlansRoute on GoRouteData {
  static ViewWorkoutPlansRoute _fromState(GoRouterState state) =>
      ViewWorkoutPlansRoute($extra: state.extra as UserEntity);

  ViewWorkoutPlansRoute get _self => this as ViewWorkoutPlansRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach-overview/create-guidance/view-workout-plan',
  );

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

mixin $ViewAllDietRoute on GoRouteData {
  static ViewAllDietRoute _fromState(GoRouterState state) =>
      ViewAllDietRoute($extra: state.extra as UserEntity);

  ViewAllDietRoute get _self => this as ViewAllDietRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach-overview/create-guidance/view-all-diet-plan',
  );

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

mixin $CoachMutaStoreRoute on GoRouteData {
  static CoachMutaStoreRoute _fromState(GoRouterState state) =>
      const CoachMutaStoreRoute();

  @override
  String get location => GoRouteData.$location('/coach/muta-store');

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

mixin $CoachSearchProductRoute on GoRouteData {
  static CoachSearchProductRoute _fromState(GoRouterState state) =>
      const CoachSearchProductRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/muta-store/search-product');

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

mixin $CoachProductCategoriesRoute on GoRouteData {
  static CoachProductCategoriesRoute _fromState(GoRouterState state) =>
      CoachProductCategoriesRoute(
        categoryName: state.uri.queryParameters['category-name']!,
        categoryId: state.uri.queryParameters['category-id']!,
      );

  CoachProductCategoriesRoute get _self => this as CoachProductCategoriesRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/muta-store/product-categories',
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

mixin $CoachFavoriteProductRoute on GoRouteData {
  static CoachFavoriteProductRoute _fromState(GoRouterState state) =>
      const CoachFavoriteProductRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/muta-store/favorite-product');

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

mixin $CoachProductRoute on GoRouteData {
  static CoachProductRoute _fromState(GoRouterState state) =>
      CoachProductRoute($extra: state.extra as Map<String, dynamic>?);

  CoachProductRoute get _self => this as CoachProductRoute;

  @override
  String get location => GoRouteData.$location('/coach/muta-store/product');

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

mixin $CoachCartRoute on GoRouteData {
  static CoachCartRoute _fromState(GoRouterState state) =>
      const CoachCartRoute();

  @override
  String get location => GoRouteData.$location('/coach/muta-store/cart');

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

mixin $CoachOrderHistoryRoute on GoRouteData {
  static CoachOrderHistoryRoute _fromState(GoRouterState state) =>
      const CoachOrderHistoryRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/muta-store/order-history');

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

mixin $CoachPaymentConfirmedRoute on GoRouteData {
  static CoachPaymentConfirmedRoute _fromState(GoRouterState state) =>
      CoachPaymentConfirmedRoute(amount: state.uri.queryParameters['amount']!);

  CoachPaymentConfirmedRoute get _self => this as CoachPaymentConfirmedRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/muta-store/payment-confirmed',
    queryParams: {'amount': _self.amount},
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

mixin $CoachSelectPaymentRoute on GoRouteData {
  static CoachSelectPaymentRoute _fromState(GoRouterState state) =>
      CoachSelectPaymentRoute(
        totalItems: int.parse(state.uri.queryParameters['total-items']!),
        amount: num.parse(state.uri.queryParameters['amount']!),
        deliveryFee: num.parse(state.uri.queryParameters['delivery-fee']!),
        orderId: state.uri.queryParameters['order-id'],
      );

  CoachSelectPaymentRoute get _self => this as CoachSelectPaymentRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/muta-store/select-payment',
    queryParams: {
      'total-items': _self.totalItems.toString(),
      'amount': _self.amount.toString(),
      'delivery-fee': _self.deliveryFee.toString(),
      if (_self.orderId != null) 'order-id': _self.orderId,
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

mixin $CoachChatListRoute on GoRouteData {
  static CoachChatListRoute _fromState(GoRouterState state) =>
      const CoachChatListRoute();

  @override
  String get location => GoRouteData.$location('/coach/chat');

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

mixin $CoachChatRoute on GoRouteData {
  static CoachChatRoute _fromState(GoRouterState state) =>
      CoachChatRoute(chatId: state.pathParameters['chatId']!);

  CoachChatRoute get _self => this as CoachChatRoute;

  @override
  String get location =>
      GoRouteData.$location('/coach/chat/${Uri.encodeComponent(_self.chatId)}');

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

mixin $ViewUserScreenRoute on GoRouteData {
  static ViewUserScreenRoute _fromState(GoRouterState state) =>
      ViewUserScreenRoute(
        chatId: state.pathParameters['chatId']!,
        $extra: state.extra as UserEntity,
      );

  ViewUserScreenRoute get _self => this as ViewUserScreenRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/chat/${Uri.encodeComponent(_self.chatId)}/view-user',
  );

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

mixin $ViewUserFitnessAnalysisRoute on GoRouteData {
  static ViewUserFitnessAnalysisRoute _fromState(GoRouterState state) =>
      ViewUserFitnessAnalysisRoute(
        chatId: state.pathParameters['chatId']!,
        $extra: state.extra as UserEntity,
      );

  ViewUserFitnessAnalysisRoute get _self =>
      this as ViewUserFitnessAnalysisRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/chat/${Uri.encodeComponent(_self.chatId)}/view-user/analytics',
  );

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

mixin $CoachUserProfileRoute on GoRouteData {
  static CoachUserProfileRoute _fromState(GoRouterState state) =>
      const CoachUserProfileRoute();

  @override
  String get location => GoRouteData.$location('/coach/profile');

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

mixin $CoachPersonalOverviewRoute on GoRouteData {
  static CoachPersonalOverviewRoute _fromState(GoRouterState state) =>
      const CoachPersonalOverviewRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/profile/personal-overview');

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

mixin $CoachAccountSettingRoute on GoRouteData {
  static CoachAccountSettingRoute _fromState(GoRouterState state) =>
      const CoachAccountSettingRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/profile/account-setting');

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

mixin $CoachPhoneNumberVerificationRoute on GoRouteData {
  static CoachPhoneNumberVerificationRoute _fromState(GoRouterState state) =>
      const CoachPhoneNumberVerificationRoute();

  @override
  String get location => GoRouteData.$location(
    '/coach/profile/account-setting/phone-number-verification',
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

mixin $CoachSupportRoute on GoRouteData {
  static CoachSupportRoute _fromState(GoRouterState state) =>
      const CoachSupportRoute();

  @override
  String get location => GoRouteData.$location('/coach/profile/support');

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

mixin $CoachSecurityRoute on GoRouteData {
  static CoachSecurityRoute _fromState(GoRouterState state) =>
      const CoachSecurityRoute();

  @override
  String get location => GoRouteData.$location('/coach/profile/security');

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

mixin $CoachChangePasswordRoute on GoRouteData {
  static CoachChangePasswordRoute _fromState(GoRouterState state) =>
      const CoachChangePasswordRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/profile/security/change-password');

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

mixin $CoachVerificationRoute on GoRouteData {
  static CoachVerificationRoute _fromState(GoRouterState state) =>
      const CoachVerificationRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach/profile/coach-verification-screen');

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

mixin $CoachForumRoute on GoRouteData {
  static CoachForumRoute _fromState(GoRouterState state) =>
      const CoachForumRoute();

  @override
  String get location => GoRouteData.$location('/coach/forum');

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

mixin $CoachForumViewUserProfileRoute on GoRouteData {
  static CoachForumViewUserProfileRoute _fromState(GoRouterState state) =>
      CoachForumViewUserProfileRoute($extra: state.extra as UserEntity);

  CoachForumViewUserProfileRoute get _self =>
      this as CoachForumViewUserProfileRoute;

  @override
  String get location => GoRouteData.$location('/coach/forum/view-user');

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

mixin $CoachCallHistoryRoute on GoRouteData {
  static CoachCallHistoryRoute _fromState(GoRouterState state) =>
      const CoachCallHistoryRoute();

  @override
  String get location => GoRouteData.$location('/coach-call-history');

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

mixin $CoachNotificationRoute on GoRouteData {
  static CoachNotificationRoute _fromState(GoRouterState state) =>
      const CoachNotificationRoute();

  @override
  String get location => GoRouteData.$location('/coach/notification');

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

mixin $CoachVideoCallRoute on GoRouteData {
  static CoachVideoCallRoute _fromState(GoRouterState state) =>
      const CoachVideoCallRoute();

  @override
  String get location => GoRouteData.$location('/coach/video-call');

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

mixin $CoachVoiceCallRoute on GoRouteData {
  static CoachVoiceCallRoute _fromState(GoRouterState state) =>
      const CoachVoiceCallRoute();

  @override
  String get location => GoRouteData.$location('/coach/voice-call');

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

mixin $CoachWorkoutRoute on GoRouteData {
  static CoachWorkoutRoute _fromState(GoRouterState state) =>
      const CoachWorkoutRoute();

  @override
  String get location => GoRouteData.$location('/coach/workout');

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

mixin $CoachWorkoutDetailsRoute on GoRouteData {
  static CoachWorkoutDetailsRoute _fromState(GoRouterState state) =>
      CoachWorkoutDetailsRoute($extra: state.extra as WorkoutPlanEntity?);

  CoachWorkoutDetailsRoute get _self => this as CoachWorkoutDetailsRoute;

  @override
  String get location =>
      GoRouteData.$location('/coach/workout/workout-details');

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

mixin $CoachWorkoutCategoryRoute on GoRouteData {
  static CoachWorkoutCategoryRoute _fromState(GoRouterState state) =>
      CoachWorkoutCategoryRoute(
        categoryName: state.uri.queryParameters['category-name']!,
        categoryId: state.uri.queryParameters['category-id']!,
      );

  CoachWorkoutCategoryRoute get _self => this as CoachWorkoutCategoryRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/workout/workout-category',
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

mixin $CoachDietRoute on GoRouteData {
  static CoachDietRoute _fromState(GoRouterState state) =>
      const CoachDietRoute();

  @override
  String get location => GoRouteData.$location('/coach/diet');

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

mixin $CoachDietCategoryScreenRoute on GoRouteData {
  static CoachDietCategoryScreenRoute _fromState(GoRouterState state) =>
      CoachDietCategoryScreenRoute(
        categoryId: state.pathParameters['categoryId']!,
        categoryName: state.uri.queryParameters['category-name']!,
      );

  CoachDietCategoryScreenRoute get _self =>
      this as CoachDietCategoryScreenRoute;

  @override
  String get location => GoRouteData.$location(
    '/coach/diet/category/${Uri.encodeComponent(_self.categoryId)}',
    queryParams: {'category-name': _self.categoryName},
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

mixin $CoachDietDetailsRoute on GoRouteData {
  static CoachDietDetailsRoute _fromState(GoRouterState state) =>
      CoachDietDetailsRoute($extra: state.extra as DietPlanEntity?);

  CoachDietDetailsRoute get _self => this as CoachDietDetailsRoute;

  @override
  String get location => GoRouteData.$location('/coach/diet/diet-details');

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
