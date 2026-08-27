import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:muta_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/features/analysis/bloc/weight_trend_bloc/weight_trend_bloc.dart';

import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';

import 'package:muta_app/features/chats/bloc/chat_list_bloc/chat_list_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_overview_bloc/coach_overview_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_performance_bloc/coach_performance_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_stats_bloc/coach_stats_bloc.dart';
import 'package:muta_app/features/customer_support/presentation/bloc/customer_support_bloc/customer_support_bloc.dart';
import 'package:muta_app/features/diet/bloc/coach_recommended_diet_plan/coach_recommended_diet_plan_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/features/forum/bloc/forum_bloc/forum_bloc.dart';
import 'package:muta_app/features/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/features/home/blocs/home_bloc/home_bloc.dart';
import 'package:muta_app/features/home/blocs/recommended_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/features/home/blocs/recommended_workout_plans_bloc/recommended_workout_plans_bloc.dart';
import 'package:muta_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/cart_bloc/cart_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/favorite_product_bloc/favorite_product_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/muta_store_bloc/muta_store_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/order_bloc/order_bloc.dart';
import 'package:muta_app/features/notification/bloc/notification_bloc.dart';

import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc.dart';
import 'package:muta_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';
import 'package:muta_app/features/workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workout_plan_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:provider/single_child_widget.dart';

import '../features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart';
import '../features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc.dart';
import '../features/workout_plans/bloc/recommend_workout_bloc/recommend_workout_bloc.dart';

final List<SingleChildWidget> blocProviders = [
  BlocProvider(
    create: (context) {
      return HomeBloc(
        healthNuggetRepository: sl(),
        challengeRepository: sl(),
        dietRepository: sl(),
        workoutPlanRepository: sl(),
        analysisrepository: sl(),
        subscriptionRepository: sl(),
      );
    },
  ),
  BlocProvider(
    lazy: false,
    create: (context) {
      return HealthNuggetBloc(healthNuggetRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return WeeklyChallengeBloc(challengeRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return DailyChallengeBloc(challengeRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return RecommendDietBloc(dietRepository: sl<IDietRepository>());
    },
  ),
  BlocProvider(
    create: (context) {
      return RecommendedWorkoutPlansBloc(
        workoutRepository: sl<IWorkoutPlanRepository>(),
      );
    },
  ),
  BlocProvider(
    create: (context) {
      return UserBottomNavigationBloc();
    },
  ),
  BlocProvider(
    create: (context) {
      return CoachNavigationBloc();
    },
  ),
  BlocProvider(
    create: (context) {
      return MutaStoreBloc(productRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return OrderBloc(repository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return CartBloc(cartRepository: sl());
    },
  ),

  BlocProvider(
    create: (context) {
      return DietScreenBloc(dietRepository: sl());
    },
  ),

  BlocProvider(
    create: (context) {
      return WorkoutScreenBloc(workoutPlanRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return ForumBloc(repository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return AnalysisScreenBloc(analysisrepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return WeightTrendBloc(analysisRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return NotificationBloc(
        notificationRepository: sl(),
        loaderService: sl(),
      );
    },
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
  BlocProvider(
    create: (context) {
      return CoachOverviewBloc(
        coachDashboardRepository: sl(),
        healthNuggetRepository: sl(),
        callRepository: sl(),
      );
    },
  ),
  BlocProvider(
    create: (context) {
      return CoachPerformanceBloc(coachDashboardRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return CoachStatsBloc(coachDashboardRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return ManageSubcriptionBloc(
        subscriptionRepository: sl(),
        userRepository: sl(),
      );
    },
  ),
  BlocProvider(
    create: (context) {
      return CustomerSupportBloc(repository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return RecommendDietPlanBloc(dietPlanRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return RecommendWorkoutBloc(workoutPlanRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return CoachRecommendedDietPlanBloc(dietPlanRepository: sl());
    },
  ),
  BlocProvider(
    create: (context) {
      return CoachRecommendedWorkoutPlanBloc(workoutPlanRepository: sl());
    },
  ),
  BlocProvider(
    lazy: false,
    create: (context) {
      return NotificationReminderBloc(
        notificationReminderLocalDatasource:
            sl<NotificationReminderLocalDatasource>(),
      );
    },
  ),
];
