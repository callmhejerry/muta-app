import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/authentication/presentation/auth_routes.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommeded_workout_plan.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommended_dietplan_screen.dart';
import 'package:muta_app/features/diet/bloc/diet_category_bloc/diet_category_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/features/home/presentation/screens/daily_challenge_screen.dart';
import 'package:muta_app/features/home/presentation/screens/weekly_challenge_screen.dart';
import 'package:muta_app/features/onboarding/presentation/onboarding_routes.dart';
import 'package:muta_app/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:muta_app/features/subscription/bloc/redeem_subscription_bloc/redeem_subscription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/view_gift_code_bloc/view_gift_code_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/redeem_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/view_redeem_code_screen.dart';
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_category_bloc/workout_category_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc.dart';
import 'package:muta_app/features/workout_plans/domain/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
import 'package:muta_app/features/notification/presentation/screen/notification_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router/coach_shell_route.dart';
import 'package:muta_app/router/user_shell_route.dart';
import 'package:muta_app/router/redirect.dart';
import 'package:muta_app/router/go_router_refresh_stream.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/features/subscription/presentation/subscription_route.dart';

export 'user_shell_route.dart' hide $appRoutes;
export 'coach_shell_route.dart' hide $appRoutes;
export '../features/authentication/presentation/auth_routes.dart' hide $appRoutes;
export '../features/onboarding/presentation/onboarding_routes.dart' hide $appRoutes;
export '../features/user_profile/presentation/user_profile_routes.dart' hide $appRoutes;
export '../features/subscription/presentation/subscription_route.dart' hide $appRoutes;

part 'router.g.dart';

abstract class AppRouter {
  static GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static late final GoRouter router;
  static bool _isInitialized = false;

  static void setupRouter(AuthBloc authBloc) {
    if (_isInitialized) return;
    _isInitialized = true;
    router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: '/splash',
      debugLogDiagnostics: kDebugMode,
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) {
        return redirectLogic(
          currentPath: state.uri.path,
          authBlocState: authBloc.state,
          allowedRoutes: [
            '/auth/welcome',
            '/auth/login',
            '/auth/sign-up',
            '/auth/forgot-password',
            '/auth/verify-reset-password',
            '/auth/reset-password',
            '/auth/verify-email',
            '/getting-started',
            '/getting-things-ready',
            '/onboarding',
            '/profile-image',
          ],
        );
      },
      routes: [
        $splashRoute,
        $coachShellRouteData,
        $userShellRouteData,
        ...userProfileRoutes,
        ...subscriptionRoutes,
        ...authRoutes,
        ...onboardingRoutes,
        ...$appRoutes,
      ],
    );
  }
}

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}

@TypedGoRoute<RedeemSubscriptionRoute>(path: '/redeem-code')
class RedeemSubscriptionRoute extends GoRouteData
    with $RedeemSubscriptionRoute {
  const RedeemSubscriptionRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => RedeemSubscriptionBloc(subscriptionRepository: sl()),
      child: RedeemSubscriptionScreen(),
    );
  }
}

@TypedGoRoute<ViewRedeemCodeRoute>(path: '/view-redeem-code-screen')
class ViewRedeemCodeRoute extends GoRouteData with $ViewRedeemCodeRoute {
  const ViewRedeemCodeRoute({this.paystackReferenceCode});
  final String? paystackReferenceCode;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ViewGiftCodeBloc(subscriptionRepository: sl()),
      child: ViewRedeemCodeScreen(
        paystackReferenceCode: paystackReferenceCode ?? '',
      ),
    );
  }
}

@TypedGoRoute<ViewWorkoutPlansRoute>(path: '/view-workout-plan')
class ViewWorkoutPlansRoute extends GoRouteData with $ViewWorkoutPlansRoute {
  const ViewWorkoutPlansRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ViewWorkoutPlansScreen();
}

@TypedGoRoute<ViewAllDietRoute>(path: '/all-diet')
class ViewAllDietRoute extends GoRouteData with $ViewAllDietRoute {
  const ViewAllDietRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ViewAllDietScreen();
}

@TypedGoRoute<ViewRecommendedDietplanRoute>(path: '/view-recommended-dietplan')
class ViewRecommendedDietplanRoute extends GoRouteData
    with $ViewRecommendedDietplanRoute {
  const ViewRecommendedDietplanRoute({
    this.coachImage,
    required this.coachName,
    required this.isVerified,
    required this.coachId,
  });
  final String? coachImage;
  final String coachName;
  final bool isVerified;
  final String coachId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ViewRecommendedDietplanScreen(
      coachImage: coachImage,
      coachName: coachName,
      coachId: coachId,
      isVerified: isVerified,
    );
  }
}

@TypedGoRoute<ViewRecommededWorkoutPlanRoute>(
  path: '/view-recommended-workoutplan',
)
class ViewRecommededWorkoutPlanRoute extends GoRouteData
    with $ViewRecommededWorkoutPlanRoute {
  const ViewRecommededWorkoutPlanRoute({
    this.coachImage,
    required this.coachName,
    required this.isVerified,
    required this.coachId,
  });
  final String? coachImage;
  final String coachName;
  final bool isVerified;
  final String coachId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ViewRecommededWorkoutPlan(
      coachImage: coachImage,
      coachName: coachName,
      isVerified: isVerified,
      coachId: coachId,
    );
  }
}

@TypedGoRoute<WorkoutCategoryRoute>(path: '/workout-category')
class WorkoutCategoryRoute extends GoRouteData with $WorkoutCategoryRoute {
  const WorkoutCategoryRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => WorkoutCategoryBloc(workoutRepository: sl()),
      child: WorkoutCategoryScreen(
        categoryName: categoryName,
        categoryId: categoryId,
      ),
    );
  }
}

@TypedGoRoute<DietCategoryRoute>(path: '/diet-category')
class DietCategoryRoute extends GoRouteData with $DietCategoryRoute {
  const DietCategoryRoute({
    required this.categoryName,
    required this.categoryId,
  });
  final String categoryName;
  final String categoryId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => DietCategoryBloc(dietRepository: sl()),
      child: DietCategoryScreen(
        categoryName: categoryName,
        categoryId: categoryId,
      ),
    );
  }
}

@TypedGoRoute<WorkoutDetailsRoute>(path: '/workout-details')
class WorkoutDetailsRoute extends GoRouteData with $WorkoutDetailsRoute {
  const WorkoutDetailsRoute({required this.$extra});
  final WorkoutPlanEntity? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          WorkoutDetailsBloc(workoutPlan: $extra!, workoutPlanRepository: sl()),
      child: WorkoutDetailsScreen(),
    );
  }
}

@TypedGoRoute<DietDetailsRoute>(path: '/diet-details')
class DietDetailsRoute extends GoRouteData with $DietDetailsRoute {
  const DietDetailsRoute({required this.$extra});
  final DietPlanEntity? $extra;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          DietPlanBloc(dietPlan: $extra!, dietRepository: sl())
            ..getDietMealPlans(dietPlanId: $extra!.id),
      child: DietDetailsScreen(),
    );
  }
}

@TypedGoRoute<DailyChallengeRoute>(path: '/daily-challenge')
class DailyChallengeRoute extends GoRouteData with $DailyChallengeRoute {
  const DailyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DailyChallengeScreen();
}

@TypedGoRoute<WeeklyChallengeRoute>(path: '/weekly-challenge')
class WeeklyChallengeRoute extends GoRouteData with $WeeklyChallengeRoute {
  const WeeklyChallengeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      WeeklyChallengeScreen();
}

@TypedGoRoute<NotificationRoute>(path: '/notification')
class NotificationRoute extends GoRouteData with $NotificationRoute {
  const NotificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}

@TypedGoRoute<CoachProfileRootRoute>(path: '/coach-profile')
class CoachProfileRootRoute extends GoRouteData with $CoachProfileRootRoute {
  const CoachProfileRootRoute({required this.$extra});
  final Map<String, dynamic>? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final data = $extra!;
    return CoachProfileScreen(
      fullname: data['fullName'],
      gender: data['gender'],
      image: data['image'],
      isVerified: data['isVerified'],
      location: data['location'],
      specialties: data['specialties'],
      yearsOfExperience: data['yearsOfExperience'],
    );
  }
}

@TypedGoRoute<ChatListRootRoute>(path: '/chat-list')
class ChatListRootRoute extends GoRouteData with $ChatListRootRoute {
  const ChatListRootRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => ChatListScreen();
}

@TypedGoRoute<ChatRootRoute>(path: '/chat')
class ChatRootRoute extends GoRouteData with $ChatRootRoute {
  const ChatRootRoute({required this.chatId});
  final String chatId;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ChatScreen(chatId: chatId);
}

@TypedGoRoute<VoiceCallRoute>(path: '/voice-call')
class VoiceCallRoute extends GoRouteData with $VoiceCallRoute {
  const VoiceCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VoiceCallScreen();
}

@TypedGoRoute<VideoCallRoute>(path: '/video-call')
class VideoCallRoute extends GoRouteData with $VideoCallRoute {
  const VideoCallRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => VideoCallScreen();
}

@TypedGoRoute<CallHistoryRootRoute>(path: '/call-history')
class CallHistoryRootRoute extends GoRouteData with $CallHistoryRootRoute {
  const CallHistoryRootRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CallHistoryBloc(callRepository: sl()),
      child: CallHistoryScreen(),
    );
  }
}
