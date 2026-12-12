import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';
import 'package:muta_app/locator.dart';

// User Blocs
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/user_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/recommended_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/recommended_workout_plans_bloc/recommended_workout_plans_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';

// Coach Blocs
import 'package:muta_app/shared_features/coach/bloc/coach_overview_bloc/coach_overview_bloc.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_performance_bloc/coach_performance_bloc.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_stats_bloc/coach_stats_bloc.dart';
import 'package:muta_app/coach_app/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/coach_recommended_diet_plan/coach_recommended_diet_plan_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workout_plan_bloc.dart';

// Shared Blocs
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/shared_features/chats/bloc/chat_list_bloc/chat_list_bloc.dart';
import 'package:muta_app/shared_features/customer_support/presentation/bloc/customer_support_bloc/customer_support_bloc.dart';
import 'package:muta_app/shared_features/forum/bloc/forum_bloc/forum_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/home_bloc/home_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/muta_store_bloc/muta_store_bloc.dart';
import 'package:muta_app/shared_features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/shared_features/notification/bloc/notification_bloc.dart';

import 'package:muta_app/user_app/features/user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/user_app/features/workout_plans/bloc/recommend_workout_bloc/recommend_workout_bloc.dart';

import '../user_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../user_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_bloc.dart';

final List<SingleChildWidget> sharedBlocProviders = [
  BlocProvider(create: (context) => MutaStoreBloc(productRepository: sl())),
  BlocProvider(
    lazy: false,
    create: (context) => HealthNuggetBloc(healthNuggetRepository: sl()),
  ),
  BlocProvider(create: (context) => OrderBloc(repository: sl())),
  BlocProvider(create: (context) => CartBloc(cartRepository: sl())),
  BlocProvider(create: (context) => ForumBloc(repository: sl())),
  BlocProvider(
    create: (context) =>
        NotificationBloc(notificationRepository: sl(), loaderService: sl()),
  ),
  BlocProvider(
    create: (context) => PaymentSubscriptionBloc(subscriptionRepository: sl()),
  ),
  BlocProvider(
    create: (context) => FavoriteProductBloc(productRepository: sl()),
  ),
  BlocProvider(create: (context) => ChatListBloc(chatRepository: sl())),
  BlocProvider(
    lazy: false,
    create: (context) => CallBloc(agoraService: sl(), callRepository: sl()),
  ),
  BlocProvider(
    create: (context) =>
        ForumSyncBloc(forumRepository: sl(), webSocketClient: sl()),
  ),
  BlocProvider(
    create: (context) =>
        PrivateChatSyncBloc(chatRepository: sl(), webSocketClient: sl()),
  ),

  BlocProvider(create: (context) => CustomerSupportBloc(repository: sl())),
  BlocProvider(
    create: (context) => RecommendDietPlanBloc(dietPlanRepository: sl()),
  ),
  BlocProvider(
    create: (context) => RecommendWorkoutBloc(workoutPlanRepository: sl()),
  ),
  BlocProvider(
    lazy: false,
    create: (context) =>
        NotificationReminderBloc(notificationReminderLocalDatasource: sl()),
  ),
];

final List<SingleChildWidget> userBlocProviders = [
  BlocProvider(
    create: (context) => HomeBloc(
      healthNuggetRepository: sl(),
      challengeRepository: sl(),
      dietRepository: sl(),
      workoutPlanRepository: sl(),
      analysisrepository: sl(),
      subscriptionRepository: sl(),
    ),
  ),

  BlocProvider(
    create: (context) => ManageSubcriptionBloc(
      subscriptionRepository: sl(),
      userRepository: sl(),
    ),
  ),
  BlocProvider(
    lazy: false,
    create: (context) => WeeklyChallengeBloc(challengeRepository: sl()),
  ),
  BlocProvider(
    lazy: false,
    create: (context) => DailyChallengeBloc(challengeRepository: sl()),
  ),
  BlocProvider(create: (context) => RecommendDietBloc(dietRepository: sl())),
  BlocProvider(
    create: (context) => RecommendedWorkoutPlansBloc(workoutRepository: sl()),
  ),
  BlocProvider(create: (context) => UserBottomNavigationBloc()),
  BlocProvider(create: (context) => DietScreenBloc(dietRepository: sl())),
  BlocProvider(
    create: (context) => WorkoutScreenBloc(workoutPlanRepository: sl()),
  ),
  BlocProvider(
    create: (context) => AnalysisScreenBloc(analysisrepository: sl()),
  ),
  BlocProvider(create: (context) => WeightTrendBloc(analysisRepository: sl())),
  BlocProvider(
    create: (context) => CoachRecommendedDietPlanBloc(dietPlanRepository: sl()),
  ),
  BlocProvider(
    create: (context) =>
        CoachRecommendedWorkoutPlanBloc(workoutPlanRepository: sl()),
  ),
];

final List<SingleChildWidget> coachBlocProviders = [
  BlocProvider(create: (context) => CoachNavigationBloc()),
  BlocProvider(
    create: (context) => CoachOverviewBloc(
      coachDashboardRepository: sl(),
      healthNuggetRepository: sl(),
      callRepository: sl(),
    ),
  ),
  BlocProvider(
    create: (context) => CoachPerformanceBloc(coachDashboardRepository: sl()),
  ),
  BlocProvider(
    create: (context) => CoachStatsBloc(coachDashboardRepository: sl()),
  ),
  BlocProvider(
    create: (context) => CoachRecommendedDietPlanBloc(dietPlanRepository: sl()),
  ),
  BlocProvider(
    create: (context) =>
        CoachRecommendedWorkoutPlanBloc(workoutPlanRepository: sl()),
  ),
];
