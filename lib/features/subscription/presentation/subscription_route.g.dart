// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$premuimNoticeRoute];

RouteBase get $premuimNoticeRoute => GoRouteData.$route(
  path: '/premuim-notice',
  hasOverriddenOnExit: false,
  factory: $PremuimNoticeRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'muta-features',
      hasOverriddenOnExit: false,
      factory: $MutaFeaturesRoute._fromState,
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
      routes: [
        GoRouteData.$route(
          path: 'coupon-code',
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
      ],
    ),
    GoRouteData.$route(
      path: 'select-coach-screen',
      hasOverriddenOnExit: false,
      factory: $SelectCoachRoute._fromState,
    ),
  ],
);

mixin $PremuimNoticeRoute on GoRouteData {
  static PremuimNoticeRoute _fromState(GoRouterState state) =>
      const PremuimNoticeRoute();

  @override
  String get location => GoRouteData.$location('/premuim-notice');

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
  String get location => GoRouteData.$location('/premuim-notice/muta-features');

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
    '/premuim-notice/subscription-payment-confirmed',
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
      GoRouteData.$location('/premuim-notice/manage-subscription');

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

mixin $CouponCodesRoute on GoRouteData {
  static CouponCodesRoute _fromState(GoRouterState state) =>
      const CouponCodesRoute();

  @override
  String get location =>
      GoRouteData.$location('/premuim-notice/manage-subscription/coupon-code');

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
  String get location =>
      GoRouteData.$location('/premuim-notice/manage-subscription/gift-sent');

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
  String get location => GoRouteData.$location(
    '/premuim-notice/manage-subscription/gift-received',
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

mixin $SubscriptionHistoryRoute on GoRouteData {
  static SubscriptionHistoryRoute _fromState(GoRouterState state) =>
      const SubscriptionHistoryRoute();

  @override
  String get location => GoRouteData.$location(
    '/premuim-notice/manage-subscription/subscription-history',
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

mixin $SelectCoachRoute on GoRouteData {
  static SelectCoachRoute _fromState(GoRouterState state) =>
      SelectCoachRoute(couponCode: state.uri.queryParameters['coupon-code']);

  SelectCoachRoute get _self => this as SelectCoachRoute;

  @override
  String get location => GoRouteData.$location(
    '/premuim-notice/select-coach-screen',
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
