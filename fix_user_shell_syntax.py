with open('lib/router/user_shell_route.dart', 'r') as f:
    lines = f.readlines()

start_idx = -1
end_idx = -1
for i, line in enumerate(lines):
    if line.startswith('TypedGoRoute<PremuimNoticeRoute>('):
        start_idx = i
    if line.strip().startswith('TypedGoRoute<DietRoute>(path:'):
        end_idx = i
        break

if start_idx != -1 and end_idx != -1:
    correct_block = """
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
"""
    new_lines = lines[:start_idx] + [correct_block] + lines[end_idx:]
    with open('lib/router/user_shell_route.dart', 'w') as f:
        f.writelines(new_lines)
