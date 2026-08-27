import re

# Read providers
with open('user_providers.txt', 'r') as f:
    user_providers_raw = f.read()
    
with open('coach_providers.txt', 'r') as f:
    coach_providers_raw = f.read()
    
with open('lib/shared/bloc_providers.dart', 'r') as f:
    bloc_providers_content = f.read()

# Get all imports from bloc_providers
imports_list = [line for line in bloc_providers_content.split('\n') if line.startswith('import ')]
imports_str = '\n'.join(imports_list)

# We need to replace UserShellRouteData with UserDependencyRouteData in user_shell_route.dart
with open('lib/router/user_shell_route.dart', 'r') as f:
    user_shell = f.read()

# Add imports to user_shell
user_shell = imports_str + "\n" + user_shell

# Construct the new UserDependencyRouteData
user_dep_route = f"""
final GlobalKey<NavigatorState> userDependencyNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'userDependency');

@TypedShellRoute<UserDependencyRouteData>(
  routes: [
    TypedShellRoute<UserShellRouteData>(
      routes: [
        TypedGoRoute<HomeRoute>(path: '/home'),
        TypedGoRoute<DietRoute>(path: '/diet-screen'),
        TypedGoRoute<WorkoutPlansRoute>(path: '/workout-plan'),
        TypedGoRoute<ForumRoute>(path: '/forum'),
        TypedGoRoute<MutaStoreRoute>(
          path: '/muta-store',
          routes: [
            TypedGoRoute<SearchProductRoute>(path: 'search-product'),
            TypedGoRoute<ProductRoute>(path: 'product-screen'),
            TypedGoRoute<ProductCategoriesRoute>(path: 'product-categories'),
            TypedGoRoute<FavoriteProductRoute>(path: 'favorite-product'),
            TypedGoRoute<CartRoute>(path: 'cart'),
            TypedGoRoute<OrderHistoryRoute>(path: 'order-history'),
            TypedGoRoute<PaymentConfirmedRoute>(path: 'payment-confirmed'),
            TypedGoRoute<SelectPaymentRoute>(path: 'select-payment'),
          ]
        ),
        TypedGoRoute<GiftSubscriptionRoute>(
          path: '/gift-subcription',
          routes: [
            TypedGoRoute<SelectPlanRoute>(path: 'select-plan'),
          ]
        ),
      ]
    ),
  ]
)
class UserDependencyRouteData extends ShellRouteData {{
  const UserDependencyRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = userDependencyNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {{
    return MultiBlocProvider(
      providers: [
        {user_providers_raw}
      ],
      child: navigator,
    );
  }}
}}

"""

# Remove the old @TypedShellRoute<UserShellRouteData> annotation and routes array
# Find where class UserShellRouteData starts
class_index = user_shell.find('class UserShellRouteData extends ShellRouteData {')
if class_index != -1:
    # Find where @TypedShellRoute starts
    annotation_index = user_shell.rfind('@TypedShellRoute', 0, class_index)
    if annotation_index != -1:
        user_shell = user_shell[:annotation_index] + user_dep_route + user_shell[class_index:]

with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(user_shell)


# Now do the same for coach
with open('lib/router/coach_shell_route.dart', 'r') as f:
    coach_shell = f.read()

coach_shell = imports_str + "\n" + coach_shell

coach_dep_route = f"""
final GlobalKey<NavigatorState> coachDependencyNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'coachDependency');

@TypedShellRoute<CoachDependencyRouteData>(
  routes: [
    TypedShellRoute<CoachShellRouteData>(
      routes: [
        TypedGoRoute<CoachOverviewRoute>(path: '/coach-overview'),
        TypedGoRoute<CoachChatListRoute>(path: '/coach-chat-list'),
        TypedGoRoute<CoachCallHistoryRoute>(path: '/coach-call-history'),
        TypedGoRoute<CoachForumRoute>(path: '/coach-forum'),
        TypedGoRoute<CoachMutaStoreRoute>(
          path: '/coach-muta-store',
          routes: [
            TypedGoRoute<CoachSearchProductRoute>(path: 'search-product'),
            TypedGoRoute<CoachProductCategoriesRoute>(path: 'product-categories'),
            TypedGoRoute<CoachFavoriteProductRoute>(path: 'favorite-product'),
            TypedGoRoute<CoachCartRoute>(path: 'cart'),
            TypedGoRoute<CoachOrderHistoryRoute>(path: 'order-history'),
            TypedGoRoute<CoachPaymentConfirmedRoute>(path: 'payment-confirmed'),
            TypedGoRoute<CoachSelectPaymentRoute>(path: 'select-payment'),
          ]
        ),
        TypedGoRoute<CoachUserProfileRoute>(
          path: '/coach-user-profile',
          routes: [
            TypedGoRoute<CoachPersonalOverviewRoute>(path: 'coach-personal-overview'),
            TypedGoRoute<CoachAccountSettingRoute>(
              path: 'account-setting',
              routes: [
                TypedGoRoute<CoachPhoneNumberVerificationRoute>(path: 'phone-number-verification'),
              ]
            ),
            TypedGoRoute<CoachSupportRoute>(path: 'support'),
            TypedGoRoute<CoachNotificationSettingRoute>(path: 'notification-setting'),
            TypedGoRoute<CoachSecurityRoute>(
              path: 'security',
              routes: [
                TypedGoRoute<CoachChangePasswordRoute>(path: 'change-password'),
              ]
            ),
            TypedGoRoute<CoachVerificationRoute>(path: 'coach-verification-screen'),
          ]
        ),
      ]
    ),
  ]
)
class CoachDependencyRouteData extends ShellRouteData {{
  const CoachDependencyRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = coachDependencyNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {{
    return MultiBlocProvider(
      providers: [
        {coach_providers_raw}
      ],
      child: navigator,
    );
  }}
}}

"""

class_index = coach_shell.find('class CoachShellRouteData extends ShellRouteData {')
if class_index != -1:
    annotation_index = coach_shell.rfind('@TypedShellRoute', 0, class_index)
    if annotation_index != -1:
        coach_shell = coach_shell[:annotation_index] + coach_dep_route + coach_shell[class_index:]

with open('lib/router/coach_shell_route.dart', 'w') as f:
    f.write(coach_shell)

