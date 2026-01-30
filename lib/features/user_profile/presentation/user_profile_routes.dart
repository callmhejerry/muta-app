import 'package:go_router/go_router.dart';
import 'package:muta_app/router/router.dart';

import '../../analysis/presentation/screens/analysis_screen.dart';
import 'screens/user_profile_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import 'package:muta_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/change_password_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/notification_setting_screeen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/security_screen.dart';
import 'package:muta_app/features/user_profile/presentation/screens/support_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

abstract class UserProfileRoute {
  static final route = GoRoute(
    path: UserProfileScreen.path,
    name: UserProfileScreen.name,
    builder: (context, state) => const UserProfileScreen(),
    routes: [
      GoRoute(
        parentNavigatorKey: AppRouter.rootNavigatorKey,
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
        parentNavigatorKey: AppRouter.rootNavigatorKey,
        path: AccountSettingScreen.path,
        name: AccountSettingScreen.name,
        builder: (context, state) => const AccountSettingScreen(),
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
            path: PhoneNumberVerificationScreen.path,
            name: PhoneNumberVerificationScreen.name,
            builder: (context, state) {
              return BlocProvider(
                create: (context) =>
                    VerifyPhoneNumberBloc(userRepository: sl<UserRepository>()),
                child: PhoneNumberVerificationScreen(),
              );
            },
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: AppRouter.rootNavigatorKey,
        path: AnalysisScreen.path,
        name: AnalysisScreen.name,
        builder: (context, state) => const AnalysisScreen(),
      ),
      GoRoute(
        parentNavigatorKey: AppRouter.rootNavigatorKey,
        path: SupportScreen.path,
        name: SupportScreen.name,
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        parentNavigatorKey: AppRouter.rootNavigatorKey,
        path: NotificationSettingScreeen.path,
        name: NotificationSettingScreeen.name,
        builder: (context, state) => const NotificationSettingScreeen(),
      ),
      GoRoute(
        path: SecurityScreen.path,
        parentNavigatorKey: AppRouter.rootNavigatorKey,
        name: SecurityScreen.name,
        builder: (context, state) {
          return SecurityScreen();
        },
        routes: [
          GoRoute(
            parentNavigatorKey: AppRouter.rootNavigatorKey,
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
  );
}
