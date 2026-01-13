import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/features/authentication/blocs/create_account_bloc/create_account_bloc.dart';
import 'package:muta_app/features/authentication/blocs/login_bloc/login_bloc.dart';
import 'package:muta_app/features/authentication/blocs/reset_password_bloc/reset_password_bloc.dart';
import 'package:muta_app/features/authentication/blocs/verification_bloc/verification_bloc.dart';
import 'package:muta_app/features/authentication/screens/forgot_password_screen.dart';
import 'package:muta_app/features/authentication/screens/login_screen.dart';
import 'package:muta_app/features/authentication/screens/reset_password_screen.dart';
import 'package:muta_app/features/authentication/screens/sign_up_screen.dart';
import 'package:muta_app/features/authentication/screens/verify_email_screen.dart';
import 'package:muta_app/features/authentication/screens/verify_reset_password_screen.dart';
import 'package:muta_app/features/authentication/screens/welcome_screen.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/calls/presentation/screens/call_history_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/video_call_screen.dart';
import 'package:muta_app/features/calls/presentation/screens/voice_call_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_explore_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommeded_workout_plan.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommended_dietplan_screen.dart';
import 'package:muta_app/features/diet/bloc/diet_category_bloc/diet_category_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/coach_app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/home/user_app_shell.dart';
import 'package:muta_app/features/home/presentation/screens/daily_challenge_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/home/presentation/screens/weekly_challenge_screen.dart';
import 'package:muta_app/features/muta_store/bloc/checkout_bloc/checkout_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/product_category_bloc/product_category_bloc.dart';
import 'package:muta_app/features/muta_store/bloc/search_product_bloc/search_product_bloc.dart';
import 'package:muta_app/features/muta_store/entities/product_entity.dart';
import 'package:muta_app/features/muta_store/presentation/screen/cart_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/favorite_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/order_history_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/payment_confirmed_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_categories_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/search_product_screen.dart';
import 'package:muta_app/features/muta_store/presentation/screen/select_payment_screen.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/redeem_subscription_bloc/redeem_subscription_bloc.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/gift_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/manage_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/muta_features_screens.dart';
import 'package:muta_app/features/subscription/presentation/screens/premuim_notice_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/redeem_subscription_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_coach_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/select_plan_screen.dart';
import 'package:muta_app/features/subscription/presentation/screens/subscription_payment_confirmed_screen.dart';
import 'package:muta_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import 'package:muta_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/change_password_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_verification_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/notification_setting_screeen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/security_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/user_profile_screen.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_category_bloc/workout_category_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_details_bloc/workout_details_bloc.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
import 'package:muta_app/features/notification/presentation/screen/notification_screen.dart';
import 'package:muta_app/features/onboarding/blocs/onboarding_bloc/onboarding_bloc.dart';
import 'package:muta_app/features/onboarding/screens/getting_started_screen.dart';
import 'package:muta_app/features/onboarding/screens/getting_things_ready_screen.dart';
import 'package:muta_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:muta_app/features/onboarding/screens/profile_image_screen.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/locator.dart';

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
      ShellRoute(
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state, child) {
          return CoachAppShell(child: child);
        },
        routes: [
          GoRoute(
            path: CoachOverviewScreen.path,
            name: CoachOverviewScreen.name,
            redirect: (context, state) {
              try {
                final userRepository = sl.get<UserRepository>();
                final user = userRepository.user;
                if (user == null) {
                  return WelcomeScreen.path;
                }
                if (!user.isRegistrationComplete) {
                  return GettingStartedScreen.path;
                }

                return null;
              } catch (e, s) {
                if (context.mounted) {
                  showErrorMessage(
                    e.toString(),
                    context: context,
                    error: e,
                    stackTrace: s,
                  );
                }

                return WelcomeScreen.path;
              }
            },
            builder: (context, state) {
              return CoachOverviewScreen();
            },
          ),
          GoRoute(
            path: ChatListScreen.coachPath,
            name: ChatListScreen.coachName,
            builder: (context, state) {
              return ChatListScreen(showBackArrow: false);
            },
            routes: [
              GoRoute(
                path: CallHistoryScreen.coachPath,
                name: CallHistoryScreen.coachName,
                builder: (context, state) {
                  return BlocProvider(
                    create: (context) => CallHistoryBloc(callRepository: sl()),
                    child: CallHistoryScreen(),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: ForumScreen.coachPath,
            name: ForumScreen.coachName,
            builder: (context, state) {
              return ForumScreen();
            },
          ),
          GoRoute(
            path: CoachUserProfileScreen.path,
            name: CoachUserProfileScreen.name,
            builder: (context, state) {
              return CoachUserProfileScreen();
            },
            routes: [
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: CoachPersonalOverviewScreen.path,
                name: CoachPersonalOverviewScreen.name,
                builder: (context, state) => BlocProvider(
                  create: (context) => PersonalOverviewBloc(
                    userRepository: sl(),
                    imageService: sl<ImageService>(),
                  ),
                  child: const CoachPersonalOverviewScreen(),
                ),
              ),
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: AccountSettingScreen.coachPath,
                name: AccountSettingScreen.coachName,
                builder: (context, state) => const AccountSettingScreen(),
                routes: [
                  GoRoute(
                    parentNavigatorKey: rootNavigatorKey,
                    path: PhoneNumberVerificationScreen.coachPath,
                    name: PhoneNumberVerificationScreen.coachName,
                    builder: (context, state) {
                      return BlocProvider(
                        create: (context) => VerifyPhoneNumberBloc(
                          userRepository: sl<UserRepository>(),
                        ),
                        child: PhoneNumberVerificationScreen(),
                      );
                    },
                  ),
                ],
              ),
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: SupportScreen.coachPath,
                name: SupportScreen.coachName,
                builder: (context, state) => const SupportScreen(),
              ),
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: NotificationSettingScreeen.coachPath,
                name: NotificationSettingScreeen.coachName,
                builder: (context, state) => const NotificationSettingScreeen(),
              ),
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: SecurityScreen.coachPath,
                name: SecurityScreen.coachName,
                routes: [
                  GoRoute(
                    parentNavigatorKey: rootNavigatorKey,
                    path: ChangePasswordScreen.coachPath,
                    name: ChangePasswordScreen.coachName,
                    builder: (context, state) => BlocProvider(
                      create: (context) =>
                          ChangePasswordBloc(userRepository: sl()),
                      child: const ChangePasswordScreen(),
                    ),
                  ),
                ],
                builder: (context, state) {
                  return SecurityScreen();
                },
              ),

              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: CoachVerificationScreen.path,
                name: CoachVerificationScreen.name,
                builder: (context, state) => BlocProvider(
                  create: (context) => CoachVerificationBloc(
                    coachVerificationRepo: sl(),
                    filePickerService: sl(),
                    fileUploadDatasource: sl(),
                  ),
                  child: const CoachVerificationScreen(),
                ),
              ),
            ],
          ),
        ],
      ),

      ShellRoute(
        parentNavigatorKey: rootNavigatorKey,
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
                parentNavigatorKey: rootNavigatorKey,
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
      ),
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
        path: UserProfileScreen.path,
        name: UserProfileScreen.name,
        builder: (context, state) => const UserProfileScreen(),
        routes: [
          GoRoute(
            parentNavigatorKey: rootNavigatorKey,
            path: PersonalOverviewScreen.path,
            name: PersonalOverviewScreen.name,
            builder: (context, state) => BlocProvider(
              create: (context) => PersonalOverviewBloc(
                userRepository: sl(),
                imageService: sl<ImageService>(),
              ),
              child: const PersonalOverviewScreen(),
            ),
          ),
          GoRoute(
            parentNavigatorKey: rootNavigatorKey,
            path: AccountSettingScreen.path,
            name: AccountSettingScreen.name,
            builder: (context, state) => const AccountSettingScreen(),
            routes: [
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: PhoneNumberVerificationScreen.path,
                name: PhoneNumberVerificationScreen.name,
                builder: (context, state) {
                  return BlocProvider(
                    create: (context) => VerifyPhoneNumberBloc(
                      userRepository: sl<UserRepository>(),
                    ),
                    child: PhoneNumberVerificationScreen(),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            parentNavigatorKey: rootNavigatorKey,
            path: SupportScreen.path,
            name: SupportScreen.name,
            builder: (context, state) => const SupportScreen(),
          ),
          GoRoute(
            parentNavigatorKey: rootNavigatorKey,
            path: NotificationSettingScreeen.path,
            name: NotificationSettingScreeen.name,
            builder: (context, state) => const NotificationSettingScreeen(),
          ),
          GoRoute(
            path: SecurityScreen.path,
            parentNavigatorKey: rootNavigatorKey,
            name: SecurityScreen.name,
            builder: (context, state) {
              return SecurityScreen();
            },
            routes: [
              GoRoute(
                parentNavigatorKey: rootNavigatorKey,
                path: ChangePasswordScreen.path,
                name: ChangePasswordScreen.name,
                builder: (context, state) => BlocProvider(
                  create: (context) => ChangePasswordBloc(userRepository: sl()),
                  child: const ChangePasswordScreen(),
                ),
              ),
            ],
          ),
        ],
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
        name: WorkoutCategoryScreen.path,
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
        name: DietCategoryScreen.path,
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
      GoRoute(
        path: WelcomeScreen.path,
        name: WelcomeScreen.name,
        builder: (context, state) {
          return WelcomeScreen();
        },
      ),
      GoRoute(
        path: SignUpScreen.path,
        name: SignUpScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => CreateAccountBloc(authRepository: sl()),
            child: SignUpScreen(),
          );
        },
      ),
      GoRoute(
        path: LoginScreen.path,
        name: LoginScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => LoginBloc(authRepository: sl()),
            child: LoginScreen(),
          );
        },
      ),
      GoRoute(
        path: ForgotPasswordScreen.path,
        name: ForgotPasswordScreen.name,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          return ForgotPasswordScreen(email: email ?? '');
        },
      ),
      GoRoute(
        path: VerifyResetPasswordScreen.path,
        name: VerifyResetPasswordScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return BlocProvider(
            create: (context) => VerificationBloc(authRepository: sl()),
            child: VerifyResetPasswordScreen(email: email ?? ''),
          );
        },
      ),
      GoRoute(
        path: ResetPasswordScreen.path,
        name: ResetPasswordScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return BlocProvider(
            create: (context) => ResetPasswordBloc(authRepository: sl()),
            child: ResetPasswordScreen(email: email!),
          );
        },
      ),
      GoRoute(
        path: VerifyEmailScreen.path,
        name: VerifyEmailScreen.name,
        builder: (context, state) {
          final email = state.pathParameters['email'];
          return BlocProvider(
            create: (context) => VerificationBloc(authRepository: sl()),
            child: VerifyEmailScreen(email: email ?? ''),
          );
        },
      ),

      // Onboarding Routes
      GoRoute(
        path: GettingThingsReadyScreen.path,
        name: GettingThingsReadyScreen.name,
        builder: (context, state) {
          return GettingThingsReadyScreen();
        },
      ),
      GoRoute(
        path: GettingStartedScreen.path,
        name: GettingStartedScreen.name,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => OnboardingBloc(userRepository: sl()),
            child: GettingStartedScreen(),
          );
        },
      ),
      GoRoute(
        path: OnboardingScreen.path,
        name: OnboardingScreen.name,
        builder: (context, state) {
          return OnboardingScreen();
        },
      ),
      GoRoute(
        path: ProfileImageScreen.path,
        name: ProfileImageScreen.name,
        builder: (context, state) {
          final queryParam = state.uri.queryParameters;
          final firstName = queryParam['firstName'];
          return ProfileImageScreen(firstName: firstName ?? '');
        },
      ),

      /// MUTA STORE ROUTEs
      GoRoute(
        path: MutaStoreScreen.path,
        name: MutaStoreScreen.name,
        builder: (context, state) {
          return MutaStoreScreen();
        },
        routes: [
          GoRoute(
            path: SearchProductScreen.path,
            name: SearchProductScreen.name,
            builder: (context, state) {
              return BlocProvider(
                create: (context) => SearchProductBloc(productRepository: sl()),
                child: SearchProductScreen(),
              );
            },
          ),
          GoRoute(
            path: ProductCategoriesScreen.path,
            name: ProductCategoriesScreen.name,
            builder: (context, state) {
              final String categoryName =
                  state.uri.queryParameters['categoryName']!;
              final String categoryId =
                  state.uri.queryParameters['categoryId']!;
              return BlocProvider(
                create: (context) =>
                    ProductCategoryBloc(productRepository: sl()),
                child: ProductCategoriesScreen(
                  categoryId: categoryId,
                  categoryName: categoryName,
                ),
              );
            },
          ),
          GoRoute(
            path: FavoriteProductScreen.path,
            name: FavoriteProductScreen.name,
            builder: (context, state) {
              return FavoriteProductScreen();
            },
          ),
          GoRoute(
            path: CartScreen.path,
            name: CartScreen.name,
            builder: (context, state) {
              return CartScreen();
            },
          ),
          GoRoute(
            path: OrderHistoryScreen.path,
            name: OrderHistoryScreen.name,
            builder: (context, state) {
              return OrderHistoryScreen();
            },
          ),
          GoRoute(
            path: PaymentConfirmedScreen.path,
            name: PaymentConfirmedScreen.name,
            builder: (context, state) {
              final String amount = state.uri.queryParameters['amount']!;
              return PaymentConfirmedScreen(amount: amount);
            },
          ),
          GoRoute(
            path: SelectPaymentScreen.path,
            name: SelectPaymentScreen.name,
            builder: (context, state) {
              final int totalItems = int.parse(
                state.uri.queryParameters['totalItems']!,
              );
              final num amount = num.parse(
                state.uri.queryParameters['amount']!,
              );

              return BlocProvider(
                create: (context) => CheckoutBloc(repository: sl()),
                child: SelectPaymentScreen(
                  amount: amount,
                  totalItems: totalItems,
                ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: ProductScreen.path,
        name: ProductScreen.name,
        builder: (context, state) {
          final product = state.extra as Map<String, dynamic>;
          return ProductScreen(product: ProductEntity.fromJson(product));
        },
      ),

      /// COACHES
      GoRoute(
        path: CoachExploreScreen.path,
        name: CoachExploreScreen.name,
        builder: (context, state) {
          return CoachExploreScreen();
        },
      ),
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
        routes: [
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

      /// SUBSCRIBTIONS
      GoRoute(
        path: PremuimNoticeScreen.path,
        name: PremuimNoticeScreen.name,
        builder: (context, state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    GetSubscriptionBloc(subscriptionRepository: sl()),
              ),
            ],
            child: PremuimNoticeScreen(),
          );
        },
        routes: [
          GoRoute(
            path: SubscriptionPaymentConfirmedScreen.path,
            name: SubscriptionPaymentConfirmedScreen.name,
            builder: (context, state) {
              final query = state.uri.queryParameters;
              final String amount = query['amount']!;
              final String duration = query['duration']!;
              final String? isGift = query['isGift'];
              final recipientEmail = query['recipientEmail'];

              return SubscriptionPaymentConfirmedScreen(
                amount: amount,
                duration: duration,
                isGift: isGift == null || isGift == "false" ? false : true,
                recipientEmail: recipientEmail,
              );
            },
          ),
          GoRoute(
            path: ManageSubscriptionScreen.path,
            name: ManageSubscriptionScreen.name,
            builder: (context, state) {
              return ManageSubscriptionScreen();
            },
          ),
          GoRoute(
            path: MutaFeaturesScreens.path,
            name: MutaFeaturesScreens.name,
            builder: (context, state) {
              final subcriptionPlan = SubscriptionPlanEntity.fromJson(
                state.extra as Map<String, dynamic>,
              );
              return MutaFeaturesScreens(
                subscriptionPlanEntity: subcriptionPlan,
              );
            },
          ),
          GoRoute(
            path: SelectCoachScreen.path,
            name: SelectCoachScreen.name,
            builder: (context, state) {
              final email = state.uri.queryParameters['email'];
              return SelectCoachScreen(email: email);
            },
          ),
        ],
      ),
    ],
  );
}
