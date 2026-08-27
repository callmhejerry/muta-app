import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../analysis/presentation/screens/analysis_screen.dart';
import 'screens/user_profile_screen.dart';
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
import 'package:muta_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

part 'user_profile_routes.g.dart';

@TypedGoRoute<UserProfileRoute>(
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
)
class UserProfileRoute extends GoRouteData with $UserProfileRoute {
  const UserProfileRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const UserProfileScreen();
  }
}

class PersonalOverviewRoute extends GoRouteData with $PersonalOverviewRoute {
  const PersonalOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => PersonalOverviewBloc(
        userRepository: sl(),
        imageService: sl<ImageService>(),
      ),
      child: const PersonalOverviewScreen(),
    );
  }
}

class AccountSettingRoute extends GoRouteData with $AccountSettingRoute {
  const AccountSettingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AccountSettingScreen();
  }
}

class PhoneNumberVerificationRoute extends GoRouteData with $PhoneNumberVerificationRoute {
  const PhoneNumberVerificationRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => VerifyPhoneNumberBloc(userRepository: sl<IUserRepository>()),
      child: PhoneNumberVerificationScreen(),
    );
  }
}

class AnalysisRoute extends GoRouteData with $AnalysisRoute {
  const AnalysisRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AnalysisScreen();
  }
}

class SupportRoute extends GoRouteData with $SupportRoute {
  const SupportRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SupportScreen();
  }
}

class NotificationSettingRoute extends GoRouteData with $NotificationSettingRoute {
  const NotificationSettingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NotificationSettingScreeen();
  }
}

class SecurityRoute extends GoRouteData with $SecurityRoute {
  const SecurityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SecurityScreen();
  }
}

class ChangePasswordRoute extends GoRouteData with $ChangePasswordRoute {
  const ChangePasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ChangePasswordBloc(userRepository: sl()),
      child: const ChangePasswordScreen(),
    );
  }
}
List<RouteBase> get userProfileRoutes => $appRoutes;
