// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_shell_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$userShellRouteData];

RouteBase get $userShellRouteData => ShellRouteData.$route(
  navigatorKey: UserShellRouteData.$navigatorKey,
  factory: $UserShellRouteDataExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/home',
      hasOverriddenOnExit: false,
      factory: $HomeRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/diet-screen',
      hasOverriddenOnExit: false,
      factory: $DietRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/coach-profile',
      hasOverriddenOnExit: false,
      factory: $UserCoachProfileRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/chat-list',
      hasOverriddenOnExit: false,
      factory: $UserChatListRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/chat',
      hasOverriddenOnExit: false,
      factory: $UserChatRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/voice-call',
      hasOverriddenOnExit: false,
      factory: $UserVoiceCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/video-call',
      hasOverriddenOnExit: false,
      factory: $UserVideoCallRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/call-history',
      hasOverriddenOnExit: false,
      factory: $UserCallHistoryRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/workout-plan',
      hasOverriddenOnExit: false,
      factory: $WorkoutPlansRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/forum',
      hasOverriddenOnExit: false,
      factory: $ForumRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/muta-store',
      hasOverriddenOnExit: false,
      factory: $MutaStoreRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'search-product',
          hasOverriddenOnExit: false,
          factory: $SearchProductRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'product-screen',
          hasOverriddenOnExit: false,
          factory: $ProductRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'product-categories',
          hasOverriddenOnExit: false,
          factory: $ProductCategoriesRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'favorite-product',
          hasOverriddenOnExit: false,
          factory: $FavoriteProductRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'cart',
          hasOverriddenOnExit: false,
          factory: $CartRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'order-history',
          hasOverriddenOnExit: false,
          factory: $OrderHistoryRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'payment-confirmed',
          hasOverriddenOnExit: false,
          factory: $PaymentConfirmedRoute._fromState,
        ),
        GoRouteData.$route(
          path: 'select-payment',
          hasOverriddenOnExit: false,
          factory: $SelectPaymentRoute._fromState,
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/gift-subcription',
      hasOverriddenOnExit: false,
      factory: $GiftSubscriptionRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'select-plan',
          hasOverriddenOnExit: false,
          factory: $SelectPlanRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $UserShellRouteDataExtension on UserShellRouteData {
  static UserShellRouteData _fromState(GoRouterState state) =>
      const UserShellRouteData();
}

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/home');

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

mixin $DietRoute on GoRouteData {
  static DietRoute _fromState(GoRouterState state) => const DietRoute();

  @override
  String get location => GoRouteData.$location('/diet-screen');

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

mixin $UserCoachProfileRoute on GoRouteData {
  static UserCoachProfileRoute _fromState(GoRouterState state) =>
      UserCoachProfileRoute($extra: state.extra as Map<String, dynamic>?);

  UserCoachProfileRoute get _self => this as UserCoachProfileRoute;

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

mixin $UserChatListRoute on GoRouteData {
  static UserChatListRoute _fromState(GoRouterState state) =>
      const UserChatListRoute();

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

mixin $UserChatRoute on GoRouteData {
  static UserChatRoute _fromState(GoRouterState state) =>
      UserChatRoute(chatId: state.uri.queryParameters['chat-id']!);

  UserChatRoute get _self => this as UserChatRoute;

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

mixin $UserVoiceCallRoute on GoRouteData {
  static UserVoiceCallRoute _fromState(GoRouterState state) =>
      const UserVoiceCallRoute();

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

mixin $UserVideoCallRoute on GoRouteData {
  static UserVideoCallRoute _fromState(GoRouterState state) =>
      const UserVideoCallRoute();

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

mixin $UserCallHistoryRoute on GoRouteData {
  static UserCallHistoryRoute _fromState(GoRouterState state) =>
      const UserCallHistoryRoute();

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

mixin $WorkoutPlansRoute on GoRouteData {
  static WorkoutPlansRoute _fromState(GoRouterState state) =>
      const WorkoutPlansRoute();

  @override
  String get location => GoRouteData.$location('/workout-plan');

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
  String get location => GoRouteData.$location('/forum');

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
  String get location => GoRouteData.$location('/muta-store');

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
  String get location => GoRouteData.$location('/muta-store/search-product');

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
  String get location => GoRouteData.$location('/muta-store/product-screen');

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
    '/muta-store/product-categories',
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
  String get location => GoRouteData.$location('/muta-store/favorite-product');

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
  String get location => GoRouteData.$location('/muta-store/cart');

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
  String get location => GoRouteData.$location('/muta-store/order-history');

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
    '/muta-store/payment-confirmed',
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
    '/muta-store/select-payment',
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

mixin $GiftSubscriptionRoute on GoRouteData {
  static GiftSubscriptionRoute _fromState(GoRouterState state) =>
      const GiftSubscriptionRoute();

  @override
  String get location => GoRouteData.$location('/gift-subcription');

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
    '/gift-subcription/select-plan',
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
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
