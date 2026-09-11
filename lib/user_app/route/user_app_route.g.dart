// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_app_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$userAppRoute];

RouteBase get $userAppRoute => ShellRouteData.$route(
  navigatorKey: UserAppRoute.$navigatorKey,
  factory: $UserAppRouteExtension._fromState,
  routes: [
    ShellRouteData.$route(
      navigatorKey: UserBottomNavShellRouteData.$navigatorKey,
      factory: $UserBottomNavShellRouteDataExtension._fromState,
      routes: [
        GoRouteData.$route(
          path: '/users',
          hasOverriddenOnExit: false,
          factory: $HomeRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'health-nugget',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  UserHealthNuggetScreenRoute.$parentNavigatorKey,
              factory: $UserHealthNuggetScreenRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'view-redeem-code-screen',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ViewRedeemCodeRoute.$parentNavigatorKey,
              factory: $ViewRedeemCodeRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'daily-challenge',
              hasOverriddenOnExit: false,
              parentNavigatorKey: DailyChallengeRoute.$parentNavigatorKey,
              factory: $DailyChallengeRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'weekly-challenge',
              hasOverriddenOnExit: false,
              parentNavigatorKey: WeeklyChallengeRoute.$parentNavigatorKey,
              factory: $WeeklyChallengeRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'personalized-guidance',
              hasOverriddenOnExit: false,
              parentNavigatorKey:
                  ViewPersonalizedGuidanceRoute.$parentNavigatorKey,
              factory: $ViewPersonalizedGuidanceRoute._fromState,
              routes: [
                GoRouteData.$route(
                  path: 'view-recommended-workout-plan',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      ViewRecommendedWorkoutPlanRoute.$parentNavigatorKey,
                  factory: $ViewRecommendedWorkoutPlanRoute._fromState,
                ),
                GoRouteData.$route(
                  path: 'view-recommended-dietplan',
                  hasOverriddenOnExit: false,
                  parentNavigatorKey:
                      ViewRecommendedDietplanRoute.$parentNavigatorKey,
                  factory: $ViewRecommendedDietplanRoute._fromState,
                ),
              ],
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/diet',
          hasOverriddenOnExit: false,
          factory: $DietRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'category/:categoryId',
              hasOverriddenOnExit: false,
              parentNavigatorKey: DietCategoryScreenRoute.$parentNavigatorKey,
              factory: $DietCategoryScreenRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'diet-details',
              hasOverriddenOnExit: false,
              parentNavigatorKey: DietDetailsRoute.$parentNavigatorKey,
              factory: $DietDetailsRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/workout',
          hasOverriddenOnExit: false,
          factory: $WorkoutRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'workout-details',
              hasOverriddenOnExit: false,
              parentNavigatorKey: WorkoutDetailsRoute.$parentNavigatorKey,
              factory: $WorkoutDetailsRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'workout-category',
              hasOverriddenOnExit: false,
              parentNavigatorKey: WorkoutCategoryRoute.$parentNavigatorKey,
              factory: $WorkoutCategoryRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/user/muta-store',
          hasOverriddenOnExit: false,
          factory: $MutaStoreRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'search-product',
              hasOverriddenOnExit: false,
              parentNavigatorKey: SearchProductRoute.$parentNavigatorKey,
              factory: $SearchProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'product-screen',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ProductRoute.$parentNavigatorKey,
              factory: $ProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'product-categories',
              hasOverriddenOnExit: false,
              parentNavigatorKey: ProductCategoriesRoute.$parentNavigatorKey,
              factory: $ProductCategoriesRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'favorite-product',
              hasOverriddenOnExit: false,
              parentNavigatorKey: FavoriteProductRoute.$parentNavigatorKey,
              factory: $FavoriteProductRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'cart',
              hasOverriddenOnExit: false,
              parentNavigatorKey: CartRoute.$parentNavigatorKey,
              factory: $CartRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'order-history',
              hasOverriddenOnExit: false,
              parentNavigatorKey: OrderHistoryRoute.$parentNavigatorKey,
              factory: $OrderHistoryRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'payment-confirmed',
              hasOverriddenOnExit: false,
              parentNavigatorKey: PaymentConfirmedRoute.$parentNavigatorKey,
              factory: $PaymentConfirmedRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'select-payment',
              hasOverriddenOnExit: false,
              parentNavigatorKey: SelectPaymentRoute.$parentNavigatorKey,
              factory: $SelectPaymentRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/user/forum',
          hasOverriddenOnExit: false,
          factory: $ForumRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'view-user',
              hasOverriddenOnExit: false,
              factory: $ForumViewUserProfileRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/gift-subcription',
          hasOverriddenOnExit: false,
          factory: $GiftSubscriptionRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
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
          path: 'analysis',
          hasOverriddenOnExit: false,
          factory: $AnalysisRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'support',
          hasOverriddenOnExit: false,
          factory: $SupportRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'notification-setting',
          hasOverriddenOnExit: false,
          factory: $NotificationSettingRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'security',
          hasOverriddenOnExit: false,
          factory: $SecurityRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'change-password',
          hasOverriddenOnExit: false,
          factory: $ChangePasswordRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/subscription',
      hasOverriddenOnExit: false,
      factory: $SubscriptionRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'redeem-gift',
          hasOverriddenOnExit: false,
          factory: $RedeemSubscriptionRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'subscription-payment-confirmed',
          hasOverriddenOnExit: false,
          factory: $SubscriptionPaymentConfirmedRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'manage-subscription',
          hasOverriddenOnExit: false,
          factory: $ManageSubscriptionRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'muta-features',
          hasOverriddenOnExit: false,
          factory: $MutaFeaturesRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'manage-subscription',
          hasOverriddenOnExit: false,
          factory: $ManageSubscriptionRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'coupon-codes',
          hasOverriddenOnExit: false,
          factory: $CouponCodesRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'gift-sent',
          hasOverriddenOnExit: false,
          factory: $GiftSentRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'gift-received',
          hasOverriddenOnExit: false,
          factory: $GiftReceivedRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'subscription-history',
          hasOverriddenOnExit: false,
          factory: $SubscriptionHistoryRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'select-coach',
          hasOverriddenOnExit: false,
          factory: $SelectCoachRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'coupon-codes',
          hasOverriddenOnExit: false,
          factory: $CouponCodesRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'gift-sent',
          hasOverriddenOnExit: false,
          factory: $GiftSentRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'subscription-success',
          hasOverriddenOnExit: false,
          factory: $SubscriptionSuccessScreenRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'select-plan',
          hasOverriddenOnExit: false,
          factory: $SelectPlanRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/user/notification',
      hasOverriddenOnExit: false,
      factory: $UserNotificationRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-profile',
      hasOverriddenOnExit: false,
      factory: $ViewCoachCoachProfileRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/user/video-call',
      hasOverriddenOnExit: false,
      factory: $UserVideoCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/user/voice-call',
      hasOverriddenOnExit: false,
      factory: $UserVoiceCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/user/call-history',
      hasOverriddenOnExit: false,
      factory: $UserCallHistoryRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/user/chat-list',
      hasOverriddenOnExit: false,
      factory: $UserChatListRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: ':chatId',
          hasOverriddenOnExit: false,
          factory: $UserChatRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $UserAppRouteExtension on UserAppRoute {
  static UserAppRoute _fromState(GoRouterState state) => UserAppRoute();
}

extension $UserBottomNavShellRouteDataExtension on UserBottomNavShellRouteData {
  static UserBottomNavShellRouteData _fromState(GoRouterState state) =>
      const UserBottomNavShellRouteData();
}

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/users');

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

mixin $UserHealthNuggetScreenRoute on GoRouteData {
  static UserHealthNuggetScreenRoute _fromState(GoRouterState state) =>
      const UserHealthNuggetScreenRoute();

  @override
  String get location => GoRouteData.$location('/users/health-nugget');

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

mixin $ViewRedeemCodeRoute on GoRouteData {
  static ViewRedeemCodeRoute _fromState(GoRouterState state) =>
      ViewRedeemCodeRoute(
        paystackReferenceCode:
            state.uri.queryParameters['paystack-reference-code'],
      );

  ViewRedeemCodeRoute get _self => this as ViewRedeemCodeRoute;

  @override
  String get location => GoRouteData.$location(
    '/users/view-redeem-code-screen',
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

mixin $DailyChallengeRoute on GoRouteData {
  static DailyChallengeRoute _fromState(GoRouterState state) =>
      const DailyChallengeRoute();

  @override
  String get location => GoRouteData.$location('/users/daily-challenge');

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

mixin $WeeklyChallengeRoute on GoRouteData {
  static WeeklyChallengeRoute _fromState(GoRouterState state) =>
      const WeeklyChallengeRoute();

  @override
  String get location => GoRouteData.$location('/users/weekly-challenge');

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

mixin $ViewPersonalizedGuidanceRoute on GoRouteData {
  static ViewPersonalizedGuidanceRoute _fromState(GoRouterState state) =>
      ViewPersonalizedGuidanceRoute($extra: state.extra as UserEntity);

  ViewPersonalizedGuidanceRoute get _self =>
      this as ViewPersonalizedGuidanceRoute;

  @override
  String get location => GoRouteData.$location('/users/personalized-guidance');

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

mixin $ViewRecommendedWorkoutPlanRoute on GoRouteData {
  static ViewRecommendedWorkoutPlanRoute _fromState(GoRouterState state) =>
      ViewRecommendedWorkoutPlanRoute(
        coachImage: state.uri.queryParameters['coach-image'],
        coachName: state.uri.queryParameters['coach-name']!,
        coachId: state.uri.queryParameters['coach-id']!,
        isVerified: _$boolConverter(state.uri.queryParameters['is-verified']!),
        $extra: state.extra as UserEntity?,
      );

  ViewRecommendedWorkoutPlanRoute get _self =>
      this as ViewRecommendedWorkoutPlanRoute;

  @override
  String get location => GoRouteData.$location(
    '/users/personalized-guidance/view-recommended-workout-plan',
    queryParams: {
      if (_self.coachImage != null) 'coach-image': _self.coachImage,
      'coach-name': _self.coachName,
      'coach-id': _self.coachId,
      'is-verified': _self.isVerified.toString(),
    },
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

mixin $ViewRecommendedDietplanRoute on GoRouteData {
  static ViewRecommendedDietplanRoute _fromState(GoRouterState state) =>
      ViewRecommendedDietplanRoute(
        coachImage: state.uri.queryParameters['coach-image'],
        coachName: state.uri.queryParameters['coach-name']!,
        coachId: state.uri.queryParameters['coach-id']!,
        isVerified: _$boolConverter(state.uri.queryParameters['is-verified']!),
        $extra: state.extra as UserEntity?,
      );

  ViewRecommendedDietplanRoute get _self =>
      this as ViewRecommendedDietplanRoute;

  @override
  String get location => GoRouteData.$location(
    '/users/personalized-guidance/view-recommended-dietplan',
    queryParams: {
      if (_self.coachImage != null) 'coach-image': _self.coachImage,
      'coach-name': _self.coachName,
      'coach-id': _self.coachId,
      'is-verified': _self.isVerified.toString(),
    },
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

mixin $DietRoute on GoRouteData {
  static DietRoute _fromState(GoRouterState state) => const DietRoute();

  @override
  String get location => GoRouteData.$location('/diet');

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

mixin $DietCategoryScreenRoute on GoRouteData {
  static DietCategoryScreenRoute _fromState(GoRouterState state) =>
      DietCategoryScreenRoute(
        categoryId: state.pathParameters['categoryId']!,
        categoryName: state.uri.queryParameters['category-name']!,
      );

  DietCategoryScreenRoute get _self => this as DietCategoryScreenRoute;

  @override
  String get location => GoRouteData.$location(
    '/diet/category/${Uri.encodeComponent(_self.categoryId)}',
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

mixin $DietDetailsRoute on GoRouteData {
  static DietDetailsRoute _fromState(GoRouterState state) =>
      DietDetailsRoute($extra: state.extra as DietPlanEntity?);

  DietDetailsRoute get _self => this as DietDetailsRoute;

  @override
  String get location => GoRouteData.$location('/diet/diet-details');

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

mixin $WorkoutRoute on GoRouteData {
  static WorkoutRoute _fromState(GoRouterState state) => const WorkoutRoute();

  @override
  String get location => GoRouteData.$location('/workout');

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

mixin $WorkoutDetailsRoute on GoRouteData {
  static WorkoutDetailsRoute _fromState(GoRouterState state) =>
      WorkoutDetailsRoute($extra: state.extra as WorkoutPlanEntity?);

  WorkoutDetailsRoute get _self => this as WorkoutDetailsRoute;

  @override
  String get location => GoRouteData.$location('/workout/workout-details');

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

mixin $WorkoutCategoryRoute on GoRouteData {
  static WorkoutCategoryRoute _fromState(GoRouterState state) =>
      WorkoutCategoryRoute(
        categoryName: state.uri.queryParameters['category-name']!,
        categoryId: state.uri.queryParameters['category-id']!,
      );

  WorkoutCategoryRoute get _self => this as WorkoutCategoryRoute;

  @override
  String get location => GoRouteData.$location(
    '/workout/workout-category',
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

mixin $MutaStoreRoute on GoRouteData {
  static MutaStoreRoute _fromState(GoRouterState state) =>
      const MutaStoreRoute();

  @override
  String get location => GoRouteData.$location('/user/muta-store');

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

mixin $SearchProductRoute on GoRouteData {
  static SearchProductRoute _fromState(GoRouterState state) =>
      const SearchProductRoute();

  @override
  String get location =>
      GoRouteData.$location('/user/muta-store/search-product');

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

mixin $ProductRoute on GoRouteData {
  static ProductRoute _fromState(GoRouterState state) =>
      ProductRoute($extra: state.extra as Map<String, dynamic>?);

  ProductRoute get _self => this as ProductRoute;

  @override
  String get location =>
      GoRouteData.$location('/user/muta-store/product-screen');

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

mixin $ProductCategoriesRoute on GoRouteData {
  static ProductCategoriesRoute _fromState(GoRouterState state) =>
      ProductCategoriesRoute(
        categoryName: state.uri.queryParameters['category-name']!,
        categoryId: state.uri.queryParameters['category-id']!,
      );

  ProductCategoriesRoute get _self => this as ProductCategoriesRoute;

  @override
  String get location => GoRouteData.$location(
    '/user/muta-store/product-categories',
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

mixin $FavoriteProductRoute on GoRouteData {
  static FavoriteProductRoute _fromState(GoRouterState state) =>
      const FavoriteProductRoute();

  @override
  String get location =>
      GoRouteData.$location('/user/muta-store/favorite-product');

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

mixin $CartRoute on GoRouteData {
  static CartRoute _fromState(GoRouterState state) => const CartRoute();

  @override
  String get location => GoRouteData.$location('/user/muta-store/cart');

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

mixin $OrderHistoryRoute on GoRouteData {
  static OrderHistoryRoute _fromState(GoRouterState state) =>
      const OrderHistoryRoute();

  @override
  String get location =>
      GoRouteData.$location('/user/muta-store/order-history');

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

mixin $PaymentConfirmedRoute on GoRouteData {
  static PaymentConfirmedRoute _fromState(GoRouterState state) =>
      PaymentConfirmedRoute(amount: state.uri.queryParameters['amount']!);

  PaymentConfirmedRoute get _self => this as PaymentConfirmedRoute;

  @override
  String get location => GoRouteData.$location(
    '/user/muta-store/payment-confirmed',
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

mixin $SelectPaymentRoute on GoRouteData {
  static SelectPaymentRoute _fromState(GoRouterState state) =>
      SelectPaymentRoute(
        totalItems: int.parse(state.uri.queryParameters['total-items']!),
        amount: num.parse(state.uri.queryParameters['amount']!),
        deliveryFee: num.parse(state.uri.queryParameters['delivery-fee']!),
        orderId: state.uri.queryParameters['order-id'],
      );

  SelectPaymentRoute get _self => this as SelectPaymentRoute;

  @override
  String get location => GoRouteData.$location(
    '/user/muta-store/select-payment',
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

mixin $ForumRoute on GoRouteData {
  static ForumRoute _fromState(GoRouterState state) => const ForumRoute();

  @override
  String get location => GoRouteData.$location('/user/forum');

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

mixin $ForumViewUserProfileRoute on GoRouteData {
  static ForumViewUserProfileRoute _fromState(GoRouterState state) =>
      ForumViewUserProfileRoute($extra: state.extra as UserEntity);

  ForumViewUserProfileRoute get _self => this as ForumViewUserProfileRoute;

  @override
  String get location => GoRouteData.$location('/user/forum/view-user');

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

mixin $GiftSubscriptionRoute on GoRouteData {
  static GiftSubscriptionRoute _fromState(GoRouterState state) =>
      GiftSubscriptionRoute(
        email: state.uri.queryParameters['email'],
        firstName: state.uri.queryParameters['first-name'],
        phoneNumber: state.uri.queryParameters['phone-number'],
      );

  GiftSubscriptionRoute get _self => this as GiftSubscriptionRoute;

  @override
  String get location => GoRouteData.$location(
    '/gift-subcription',
    queryParams: {
      if (_self.email != null) 'email': _self.email,
      if (_self.firstName != null) 'first-name': _self.firstName,
      if (_self.phoneNumber != null) 'phone-number': _self.phoneNumber,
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
  String get location => GoRouteData.$location('/user-profile/analysis');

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
      GoRouteData.$location('/user-profile/notification-setting');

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
  String get location => GoRouteData.$location('/user-profile/security');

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
  String get location => GoRouteData.$location('/user-profile/change-password');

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

mixin $SubscriptionRoute on GoRouteData {
  static SubscriptionRoute _fromState(GoRouterState state) =>
      const SubscriptionRoute();

  @override
  String get location => GoRouteData.$location('/subscription');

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

mixin $RedeemSubscriptionRoute on GoRouteData {
  static RedeemSubscriptionRoute _fromState(GoRouterState state) =>
      RedeemSubscriptionRoute(
        code: state.uri.queryParameters['code']!,
        gifter: state.uri.queryParameters['gifter']!,
      );

  RedeemSubscriptionRoute get _self => this as RedeemSubscriptionRoute;

  @override
  String get location => GoRouteData.$location(
    '/subscription/redeem-gift',
    queryParams: {'code': _self.code, 'gifter': _self.gifter},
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

mixin $SubscriptionPaymentConfirmedRoute on GoRouteData {
  static SubscriptionPaymentConfirmedRoute _fromState(GoRouterState state) =>
      SubscriptionPaymentConfirmedRoute(
        amount: state.uri.queryParameters['amount']!,
        duration: state.uri.queryParameters['duration']!,
        isGift: state.uri.queryParameters['is-gift'],
        paystackReference: state.uri.queryParameters['paystack-reference'],
        recipientEmail: state.uri.queryParameters['recipient-email'],
      );

  SubscriptionPaymentConfirmedRoute get _self =>
      this as SubscriptionPaymentConfirmedRoute;

  @override
  String get location => GoRouteData.$location(
    '/subscription/subscription-payment-confirmed',
    queryParams: {
      'amount': _self.amount,
      'duration': _self.duration,
      if (_self.isGift != null) 'is-gift': _self.isGift,
      if (_self.paystackReference != null)
        'paystack-reference': _self.paystackReference,
      if (_self.recipientEmail != null) 'recipient-email': _self.recipientEmail,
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

mixin $ManageSubscriptionRoute on GoRouteData {
  static ManageSubscriptionRoute _fromState(GoRouterState state) =>
      const ManageSubscriptionRoute();

  @override
  String get location =>
      GoRouteData.$location('/subscription/manage-subscription');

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

mixin $MutaFeaturesRoute on GoRouteData {
  static MutaFeaturesRoute _fromState(GoRouterState state) =>
      MutaFeaturesRoute($extra: state.extra as Map<String, dynamic>?);

  MutaFeaturesRoute get _self => this as MutaFeaturesRoute;

  @override
  String get location => GoRouteData.$location('/subscription/muta-features');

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

mixin $CouponCodesRoute on GoRouteData {
  static CouponCodesRoute _fromState(GoRouterState state) =>
      const CouponCodesRoute();

  @override
  String get location => GoRouteData.$location('/subscription/coupon-codes');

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

mixin $GiftSentRoute on GoRouteData {
  static GiftSentRoute _fromState(GoRouterState state) => const GiftSentRoute();

  @override
  String get location => GoRouteData.$location('/subscription/gift-sent');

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

mixin $GiftReceivedRoute on GoRouteData {
  static GiftReceivedRoute _fromState(GoRouterState state) =>
      const GiftReceivedRoute();

  @override
  String get location => GoRouteData.$location('/subscription/gift-received');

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

mixin $SubscriptionHistoryRoute on GoRouteData {
  static SubscriptionHistoryRoute _fromState(GoRouterState state) =>
      const SubscriptionHistoryRoute();

  @override
  String get location =>
      GoRouteData.$location('/subscription/subscription-history');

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

mixin $SelectCoachRoute on GoRouteData {
  static SelectCoachRoute _fromState(GoRouterState state) =>
      SelectCoachRoute(couponCode: state.uri.queryParameters['coupon-code']);

  SelectCoachRoute get _self => this as SelectCoachRoute;

  @override
  String get location => GoRouteData.$location(
    '/subscription/select-coach',
    queryParams: {
      if (_self.couponCode != null) 'coupon-code': _self.couponCode,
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

mixin $SubscriptionSuccessScreenRoute on GoRouteData {
  static SubscriptionSuccessScreenRoute _fromState(GoRouterState state) =>
      const SubscriptionSuccessScreenRoute();

  @override
  String get location =>
      GoRouteData.$location('/subscription/subscription-success');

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

mixin $SelectPlanRoute on GoRouteData {
  static SelectPlanRoute _fromState(GoRouterState state) => SelectPlanRoute(
    email: state.uri.queryParameters['email']!,
    phoneNumber: state.uri.queryParameters['phone-number'],
    recipientName: state.uri.queryParameters['recipient-name'],
    isGift:
        _$convertMapValue(
          'is-gift',
          state.uri.queryParameters,
          _$boolConverter,
        ) ??
        false,
  );

  SelectPlanRoute get _self => this as SelectPlanRoute;

  @override
  String get location => GoRouteData.$location(
    '/subscription/select-plan',
    queryParams: {
      'email': _self.email,
      if (_self.phoneNumber != null) 'phone-number': _self.phoneNumber,
      if (_self.recipientName != null) 'recipient-name': _self.recipientName,
      if (_self.isGift != false) 'is-gift': _self.isGift.toString(),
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

mixin $UserNotificationRoute on GoRouteData {
  static UserNotificationRoute _fromState(GoRouterState state) =>
      const UserNotificationRoute();

  @override
  String get location => GoRouteData.$location('/user/notification');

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

mixin $ViewCoachCoachProfileRoute on GoRouteData {
  static ViewCoachCoachProfileRoute _fromState(GoRouterState state) =>
      ViewCoachCoachProfileRoute($extra: state.extra as CoachProfileScreenData);

  ViewCoachCoachProfileRoute get _self => this as ViewCoachCoachProfileRoute;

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

mixin $UserVideoCallRoute on GoRouteData {
  static UserVideoCallRoute _fromState(GoRouterState state) =>
      const UserVideoCallRoute();

  @override
  String get location => GoRouteData.$location('/user/video-call');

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

mixin $UserVoiceCallRoute on GoRouteData {
  static UserVoiceCallRoute _fromState(GoRouterState state) =>
      const UserVoiceCallRoute();

  @override
  String get location => GoRouteData.$location('/user/voice-call');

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

mixin $UserCallHistoryRoute on GoRouteData {
  static UserCallHistoryRoute _fromState(GoRouterState state) =>
      const UserCallHistoryRoute();

  @override
  String get location => GoRouteData.$location('/user/call-history');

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

mixin $UserChatListRoute on GoRouteData {
  static UserChatListRoute _fromState(GoRouterState state) =>
      const UserChatListRoute();

  @override
  String get location => GoRouteData.$location('/user/chat-list');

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

mixin $UserChatRoute on GoRouteData {
  static UserChatRoute _fromState(GoRouterState state) =>
      UserChatRoute(chatId: state.pathParameters['chatId']!);

  UserChatRoute get _self => this as UserChatRoute;

  @override
  String get location => GoRouteData.$location(
    '/user/chat-list/${Uri.encodeComponent(_self.chatId)}',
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}
