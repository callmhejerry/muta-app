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
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/features/home/presentation/screens/daily_challenge_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/home/presentation/screens/weekly_challenge_screen.dart';
import 'package:muta_app/features/onboarding/presentation/onboarding_routes.dart';
import 'package:muta_app/features/subscription/bloc/redeem_subscription_bloc/redeem_subscription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/view_gift_code_bloc/view_gift_code_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/redeem_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/view_redeem_code_screen.dart';
import 'package:muta_app/features/user_profile/presentation/user_profile_routes.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_category_bloc/workout_category_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
import 'package:muta_app/features/notification/presentation/screen/notification_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router/coach_shell_route.dart';
import 'package:muta_app/router/user_shell_route.dart';
import '../features/subscription/presentation/subscription_route.dart';

abstract class AppRouter {
  static GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: HomeScreen.path,
    debugLogDiagnostics: kDebugMode,
    redirect: (context, state) {
      final isFirstTimeUser = OnboardingViewModel.isFirstTimeUser;
      if (isFirstTimeUser) {
        return OnboardingScreen.path;
      }
      return null;
    },
    routes: [
      CoachShellRoute.route,
      UserShellRoute.route,
      UserProfileRoute.route,

      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: RedeemSubscriptionScreen.path,
        name: RedeemSubscriptionScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) =>
                RedeemSubscriptionBloc(subscriptionRepository: sl()),
            child: RedeemSubscriptionScreen(),
          );
        },
      ),

      GoRoute(
        path: ViewRedeemCodeScreen.path,
        name: ViewRedeemCodeScreen.name,
        builder: (context, state) {
          final paystackReferenceCode =
              state.uri.queryParameters['paystackReferenceCode'];
          return BlocProvider(
            create: (context) => ViewGiftCodeBloc(subscriptionRepository: sl()),
            child: ViewRedeemCodeScreen(
              paystackReferenceCode: paystackReferenceCode ?? '',
            ),
          );
        },
      ),

      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ViewWorkoutPlansScreen.path,
        name: ViewWorkoutPlansScreen.name,
        builder: (context, state) => const ViewWorkoutPlansScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ViewAllDietScreen.path,
        name: ViewAllDietScreen.name,
        builder: (context, state) => const ViewAllDietScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ViewRecommendedDietplanScreen.path,
        name: ViewRecommendedDietplanScreen.name,
        builder: (context, state) {
          final coachImage = state.uri.queryParameters['coachImage'];
          final coachName = state.uri.queryParameters['coachName'];
          final isVerified = state.uri.queryParameters['isVerified'];
          final coachId = state.uri.queryParameters['coachId']!;
          return ViewRecommendedDietplanScreen(
            coachImage: coachImage,
            coachName: coachName ?? "",
            coachId: coachId,
            isVerified: isVerified == 'true',
          );
        },
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ViewRecommededWorkoutPlan.path,
        name: ViewRecommededWorkoutPlan.name,
        builder: (context, state) {
          final coachImage = state.uri.queryParameters['coachImage'];
          final coachName = state.uri.queryParameters['coachName'];
          final isVerified = state.uri.queryParameters['isVerified'];
          final coachId = state.uri.queryParameters['coachId']!;
          return ViewRecommededWorkoutPlan(
            coachImage: coachImage,
            coachName: coachName ?? "",
            isVerified: isVerified == 'true',
            coachId: coachId,
          );
        },
      ),

      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: WorkoutCategoryScreen.path,
        name: WorkoutCategoryScreen.name,
        builder: (context, state) {
          final params = state.uri.queryParameters;
          final categoryName = params['categoryName']!;
          final categoryId = params['categoryId'];
          return BlocProvider(
            create: (context) => WorkoutCategoryBloc(workoutRepository: sl()),
            child: WorkoutCategoryScreen(
              categoryName: categoryName,
              categoryId: categoryId!,
            ),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: rootNavigatorKey,
        path: DietCategoryScreen.path,
        name: DietCategoryScreen.name,
        builder: (context, state) {
          final params = state.uri.queryParameters;
          final categoryName = params['categoryName']!;
          final categoryId = params['categoryId']!;
          return BlocProvider(
            create: (context) => DietCategoryBloc(dietRepository: sl()),
            child: DietCategoryScreen(
              categoryName: categoryName,
              categoryId: categoryId,
            ),
          );
        },
      ),

      GoRoute(
        path: WorkoutDetailsScreen.path,
        name: WorkoutDetailsScreen.name,
        builder: (context, state) {
          final workoutPlan = state.extra as WorkoutPlanEntity;
          return BlocProvider(
            create: (context) => WorkoutDetailsBloc(
              workoutPlan: workoutPlan,
              workoutPlanRepository: sl(),
            ),
            child: WorkoutDetailsScreen(),
          );
        },
      ),
      GoRoute(
        path: DietDetailsScreen.path,
        name: DietDetailsScreen.name,
        builder: (context, state) {
          final dietPlan = state.extra as DietPlanEntity?;
          return BlocProvider(
            create: (context) =>
                DietPlanBloc(dietPlan: dietPlan!, dietRepository: sl())
                  ..getDietMealPlans(dietPlanId: dietPlan.id),
            child: DietDetailsScreen(),
          );
        },
      ),

      GoRoute(
        path: DailyChallengeScreen.path,
        name: DailyChallengeScreen.name,
        builder: (context, state) => DailyChallengeScreen(),
      ),
      GoRoute(
        path: WeeklyChallengeScreen.path,
        name: WeeklyChallengeScreen.name,
        builder: (context, state) => WeeklyChallengeScreen(),
      ),

      GoRoute(
        path: NotificationScreen.path,
        name: NotificationScreen.name,
        builder: (context, state) {
          return const NotificationScreen();
        },
      ),

      // Auth Routes
      ...AuthRoutes.routes,

      // Onboarding Routes
      ...OnboardingRoutes.routes,

      /// MUTA STORE ROUTEs
      // ...MutaStoreRoutes.routes,
      SubscriptionRoute.route,

      /// COACHES
      // GoRoute(
      //   path: CoachExploreScreen.path,
      //   name: CoachExploreScreen.name,
      //   builder: (context, state) {
      //     return CoachExploreScreen();
      //   },
      // ),
      GoRoute(
        path: CoachProfileScreen.path,
        name: CoachProfileScreen.name,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final String fullName = data['fullName'];
          final String gender = data['gender'];
          final String exp = data['yearsOfExperience'];
          final String location = data['location'];
          final List<String> specialties = data['specialties'];
          final String? image = data['image'];
          final bool isVerified = data['isVerified'];

          return CoachProfileScreen(
            fullname: fullName,
            gender: gender,
            image: image,
            isVerified: isVerified,
            location: location,
            specialties: specialties,
            yearsOfExperience: exp,
          );
        },
      ),

      /// CHATS
      GoRoute(
        path: ChatListScreen.path,
        name: ChatListScreen.name,
        builder: (context, state) {
          return ChatListScreen();
        },
        routes: [],
      ),
      GoRoute(
        path: ChatScreen.path,
        name: ChatScreen.name,
        builder: (context, state) {
          final chatId = state.uri.queryParameters['chatId']!;

          return ChatScreen(chatId: chatId);
        },
      ),

      /// CALLS
      GoRoute(
        path: VoiceCallScreen.path,
        name: VoiceCallScreen.name,
        builder: (context, state) {
          return VoiceCallScreen();
        },
      ),
      GoRoute(
        path: VideoCallScreen.path,
        name: VideoCallScreen.name,
        builder: (context, state) {
          return VideoCallScreen();
        },
      ),
      GoRoute(
        path: CallHistoryScreen.path,
        name: CallHistoryScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => CallHistoryBloc(callRepository: sl()),
            child: CallHistoryScreen(),
          );
        },
      ),
    ],
  );
}
