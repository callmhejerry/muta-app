import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/features/authentication/presentation/screens/welcome_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/user_app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_plan_screen.dart';
import 'package:muta_app/features/onboarding/presentation/screens/getting_started_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router/router.dart';

abstract class UserShellRoute {
  static final route = ShellRoute(
    parentNavigatorKey: AppRouter.rootNavigatorKey,
    builder: (context, state, child) {
      return UserAppShell(child: child);
    },
    routes: [
      GoRoute(
        redirect: (context, state) {
          final userRepository = sl.get<UserRepository>();
          final user = userRepository.user;
          if (user == null) {
            return WelcomeScreen.path;
          }
          if (!user.isRegistrationComplete) {
            return GettingStartedScreen.path;
          }
          return null;
        },
        path: HomeScreen.path,
        name: HomeScreen.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: DietScreen.path,
        name: DietScreen.name,
        builder: (context, state) => const DietScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: WorkoutPlansScreen.path,
        name: WorkoutPlansScreen.name,
        builder: (context, state) => const WorkoutPlansScreen(),
        routes: [],
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: ForumScreen.path,
        name: ForumScreen.name,
        builder: (context, state) => const ForumScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: AnalysisScreen.path,
        name: AnalysisScreen.name,
        builder: (context, state) => const AnalysisScreen(),
      ),
      GoRoute(
        redirect: (context, state) {
          return null;
        },
        path: GiftSubscriptionScreen.path,
        name: GiftSubscriptionScreen.name,
        builder: (context, state) => const GiftSubscriptionScreen(),
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: SelectPlanScreen.path,
            name: SelectPlanScreen.name,
            builder: (context, state) {
              final email = state.uri.queryParameters['email'];
              return BlocProvider(
                create: (context) =>
                    GetSubscriptionBloc(subscriptionRepository: sl()),
                child: SelectPlanScreen(email: email!),
              );
            },
          ),
        ],
      ),
    ],
  );
}
