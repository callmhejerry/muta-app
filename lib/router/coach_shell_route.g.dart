// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_shell_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$coachShellRouteData];

RouteBase get $coachShellRouteData => ShellRouteData.$route(
  navigatorKey: CoachShellRouteData.$navigatorKey,
  factory: $CoachShellRouteDataExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/coach-overview',
      hasOverriddenOnExit: false,
      factory: $CoachOverviewRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-profile',
      hasOverriddenOnExit: false,
      factory: $CoachCoachProfileRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/chat',
      hasOverriddenOnExit: false,
      factory: $CoachChatRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/voice-call',
      hasOverriddenOnExit: false,
      factory: $CoachVoiceCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/video-call',
      hasOverriddenOnExit: false,
      factory: $CoachVideoCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-chat-list',
      hasOverriddenOnExit: false,
      factory: $CoachChatListRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-call-history',
      hasOverriddenOnExit: false,
      factory: $CoachCallHistoryRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-forum',
      hasOverriddenOnExit: false,
      factory: $CoachForumRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-muta-store',
      hasOverriddenOnExit: false,
      factory: $CoachMutaStoreRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'search-product',
          hasOverriddenOnExit: false,
          factory: $CoachSearchProductRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'product-categories',
          hasOverriddenOnExit: false,
          factory: $CoachProductCategoriesRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'favorite-product',
          hasOverriddenOnExit: false,
          factory: $CoachFavoriteProductRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'cart',
          hasOverriddenOnExit: false,
          factory: $CoachCartRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'order-history',
          hasOverriddenOnExit: false,
          factory: $CoachOrderHistoryRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'payment-confirmed',
          hasOverriddenOnExit: false,
          factory: $CoachPaymentConfirmedRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'select-payment',
          hasOverriddenOnExit: false,
          factory: $CoachSelectPaymentRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/coach-user-profile',
      hasOverriddenOnExit: false,
      factory: $CoachUserProfileRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'coach-personal-overview',
          hasOverriddenOnExit: false,
          factory: $CoachPersonalOverviewRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'account-setting',
          hasOverriddenOnExit: false,
          factory: $CoachAccountSettingRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'phone-number-verification',
              hasOverriddenOnExit: false,
              factory: $CoachPhoneNumberVerificationRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: 'support',
          hasOverriddenOnExit: false,
          factory: $CoachSupportRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'notification-setting',
          hasOverriddenOnExit: false,
          factory: $CoachNotificationSettingRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'security',
          hasOverriddenOnExit: false,
          factory: $CoachSecurityRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'change-password',
              hasOverriddenOnExit: false,
              factory: $CoachChangePasswordRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: 'coach-verification-screen',
          hasOverriddenOnExit: false,
          factory: $CoachVerificationRoute._fromState,
        ),
      ],
    ),
  ],
);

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

mixin $CoachCoachProfileRoute on GoRouteData {
  static CoachCoachProfileRoute _fromState(GoRouterState state) =>
      CoachCoachProfileRoute($extra: state.extra as Map<String, dynamic>?);

  CoachCoachProfileRoute get _self => this as CoachCoachProfileRoute;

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

mixin $CoachChatRoute on GoRouteData {
  static CoachChatRoute _fromState(GoRouterState state) =>
      CoachChatRoute(chatId: state.uri.queryParameters['chat-id']!);

  CoachChatRoute get _self => this as CoachChatRoute;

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

mixin $CoachVoiceCallRoute on GoRouteData {
  static CoachVoiceCallRoute _fromState(GoRouterState state) =>
      const CoachVoiceCallRoute();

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

mixin $CoachVideoCallRoute on GoRouteData {
  static CoachVideoCallRoute _fromState(GoRouterState state) =>
      const CoachVideoCallRoute();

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

mixin $CoachChatListRoute on GoRouteData {
  static CoachChatListRoute _fromState(GoRouterState state) =>
      const CoachChatListRoute();

  @override
  String get location => GoRouteData.$location('/coach-chat-list');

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

mixin $CoachForumRoute on GoRouteData {
  static CoachForumRoute _fromState(GoRouterState state) =>
      const CoachForumRoute();

  @override
  String get location => GoRouteData.$location('/coach-forum');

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

mixin $CoachMutaStoreRoute on GoRouteData {
  static CoachMutaStoreRoute _fromState(GoRouterState state) =>
      const CoachMutaStoreRoute();

  @override
  String get location => GoRouteData.$location('/coach-muta-store');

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
      GoRouteData.$location('/coach-muta-store/search-product');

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
    '/coach-muta-store/product-categories',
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
      GoRouteData.$location('/coach-muta-store/favorite-product');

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

mixin $CoachCartRoute on GoRouteData {
  static CoachCartRoute _fromState(GoRouterState state) =>
      const CoachCartRoute();

  @override
  String get location => GoRouteData.$location('/coach-muta-store/cart');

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
      GoRouteData.$location('/coach-muta-store/order-history');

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
    '/coach-muta-store/payment-confirmed',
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
    '/coach-muta-store/select-payment',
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

mixin $CoachUserProfileRoute on GoRouteData {
  static CoachUserProfileRoute _fromState(GoRouterState state) =>
      const CoachUserProfileRoute();

  @override
  String get location => GoRouteData.$location('/coach-user-profile');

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
      GoRouteData.$location('/coach-user-profile/coach-personal-overview');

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
      GoRouteData.$location('/coach-user-profile/account-setting');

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
    '/coach-user-profile/account-setting/phone-number-verification',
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
  String get location => GoRouteData.$location('/coach-user-profile/support');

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

mixin $CoachNotificationSettingRoute on GoRouteData {
  static CoachNotificationSettingRoute _fromState(GoRouterState state) =>
      const CoachNotificationSettingRoute();

  @override
  String get location =>
      GoRouteData.$location('/coach-user-profile/notification-setting');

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
  String get location => GoRouteData.$location('/coach-user-profile/security');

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
      GoRouteData.$location('/coach-user-profile/security/change-password');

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
      GoRouteData.$location('/coach-user-profile/coach-verification-screen');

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
