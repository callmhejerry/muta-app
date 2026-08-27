import re

with open('user_providers.txt', 'r') as f:
    user_providers_raw = f.read()

with open('lib/router/user_shell_route.dart', 'r') as f:
    original = f.read()

# Replace the first part
original = original.replace('@TypedShellRoute<UserShellRouteData>(', 
'''final GlobalKey<NavigatorState> userDependencyNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'userDependency');

@TypedShellRoute<UserDependencyRouteData>(
  routes: [
    TypedShellRoute<UserShellRouteData>(''')

# Add top level routes
top_level_routes = """
    ),
    TypedGoRoute<PremuimNoticeRoute>(
      path: '/premuim-notice',
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<MutaFeaturesRoute>(path: 'muta-features'),
        TypedGoRoute<SubscriptionPaymentConfirmedRoute>(path: 'subscription-payment-confirmed'),
        TypedGoRoute<ManageSubscriptionRoute>(
          path: 'manage-subscription',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<CouponCodesRoute>(path: 'coupon-code'),
            TypedGoRoute<GiftSentRoute>(path: 'gift-sent'),
            TypedGoRoute<GiftReceivedRoute>(path: 'gift-received'),
            TypedGoRoute<SubscriptionHistoryRoute>(path: 'subscription-history'),
          ]
        ),
        TypedGoRoute<SelectCoachRoute>(path: 'select-coach-screen'),
      ]
    ),
    TypedGoRoute<UserProfileRoute>(
      path: '/user-profile',
      routes: <TypedGoRoute<GoRouteData>>[
        TypedGoRoute<PersonalOverviewRoute>(path: 'personal-overview'),
        TypedGoRoute<AccountSettingRoute>(
          path: 'account-setting',
          routes: <TypedGoRoute<GoRouteData>>[
             TypedGoRoute<PhoneNumberVerificationRoute>(path: 'phone-number-verification'),
          ],
        ),
        TypedGoRoute<AnalysisRoute>(path: 'analysis-screen'),
        TypedGoRoute<SupportRoute>(path: 'support'),
        TypedGoRoute<NotificationSettingRoute>(path: 'notfication-setting'),
        TypedGoRoute<SecurityRoute>(
          path: 'security-screen',
          routes: <TypedGoRoute<GoRouteData>>[
            TypedGoRoute<ChangePasswordRoute>(path: 'change-password'),
          ],
        ),
      ]
    ),
    TypedGoRoute<ViewWorkoutPlansRoute>(path: '/view-workout-plan'),
    TypedGoRoute<ViewAllDietRoute>(path: '/all-diet'),
    TypedGoRoute<ViewRecommendedDietplanRoute>(path: '/view-recommended-dietplan'),
    TypedGoRoute<ViewRecommededWorkoutPlanRoute>(path: '/view-recommended-workoutplan'),
    TypedGoRoute<WorkoutCategoryRoute>(path: '/workout-category'),
    TypedGoRoute<DietCategoryRoute>(path: '/diet-category'),
    TypedGoRoute<WorkoutDetailsRoute>(path: '/workout-details'),
    TypedGoRoute<DietDetailsRoute>(path: '/diet-details'),
    TypedGoRoute<DailyChallengeRoute>(path: '/daily-challenge'),
    TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge'),
  ]
)
class UserDependencyRouteData extends ShellRouteData {
  const UserDependencyRouteData();
  static final GlobalKey<NavigatorState> $navigatorKey = userDependencyNavigatorKey;

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return MultiBlocProvider(
      providers: [
""" + user_providers_raw + """
      ],
      child: navigator,
    );
  }
}

class UserShellRouteData extends ShellRouteData {"""

# Replace only the FIRST occurrence of class UserShellRouteData extends ShellRouteData {
original = original.replace('class UserShellRouteData extends ShellRouteData {', top_level_routes, 1)

with open('lib/shared/bloc_providers.dart', 'r') as f:
    bloc_providers_content = f.read()

imports_list = [line for line in bloc_providers_content.split('\n') if line.startswith('import ')]
imports_str = '\n'.join(imports_list)
imports_str += """
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';
import 'package:muta_app/features/subscription/presentation/subscription_route.dart';
"""

original = imports_str + "\n" + original

with open('lib/router/user_shell_route.dart', 'w') as f:
    f.write(original)
