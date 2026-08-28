import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/phone_number_verification_screen.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/screens/support_screen.dart';

import '../../../../locator.dart';
import '../../../../shared_features/coach/bloc/coach_verification_bloc/coach_verification_bloc.dart';
import '../../../../shared_features/coach/presentation/screens/coach_verification_screen.dart';
import '../../../../shared_features/shared/service/image_service.dart';
import '../../../../user_app/features/user_profile/bloc/change_password_bloc/change_password_bloc.dart';
import '../../../../user_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import '../../../../user_app/features/user_profile/bloc/verify_phone_number_bloc/verify_phone_number_bloc.dart';
import '../../../../user_app/features/user_profile/domain/repositories/user_repository.dart';
import '../../../../user_app/features/user_profile/presentation/screens/account_setting_screen.dart';
import '../../../../user_app/features/user_profile/presentation/screens/change_password_screen.dart';
import '../../../../user_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import '../../../../user_app/features/user_profile/presentation/screens/security_screen.dart';
import '../../../routes/coach_app_routes.dart';
import '../screens/coach_personal_overview_screen.dart';

const coachProfileRoutes = TypedGoRoute<CoachUserProfileRoute>(
  path: '/coach/profile',
  routes: [
    TypedGoRoute<CoachPersonalOverviewRoute>(path: 'personal-overview'),
    TypedGoRoute<CoachAccountSettingRoute>(
      path: 'account-setting',
      routes: [
        TypedGoRoute<CoachPhoneNumberVerificationRoute>(
          path: 'phone-number-verification',
        ),
      ],
    ),
    TypedGoRoute<CoachSupportRoute>(path: 'support'),
    TypedGoRoute<CoachSecurityRoute>(
      path: 'security',
      routes: [TypedGoRoute<CoachChangePasswordRoute>(path: 'change-password')],
    ),
    TypedGoRoute<CoachVerificationRoute>(path: 'coach-verification-screen'),
  ],
);

class CoachUserProfileRoute extends GoRouteData with $CoachUserProfileRoute {
  const CoachUserProfileRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CoachUserProfileScreen();
}

class CoachPersonalOverviewRoute extends GoRouteData
    with $CoachPersonalOverviewRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachPersonalOverviewRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => PersonalOverviewBloc(
        userRepository: sl(),
        imageService: sl<ImageService>(),
      ),
      child: const CoachPersonalOverviewScreen(),
    );
  }
}

class CoachAccountSettingRoute extends GoRouteData
    with $CoachAccountSettingRoute {
  const CoachAccountSettingRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AccountSettingScreen();
}

class CoachPhoneNumberVerificationRoute extends GoRouteData
    with $CoachPhoneNumberVerificationRoute {
  static final $parentNavigatorKey = coachAppNavigatorKey;
  const CoachPhoneNumberVerificationRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) =>
          VerifyPhoneNumberBloc(userRepository: sl<IUserRepository>()),
      child: PhoneNumberVerificationScreen(),
    );
  }
}

class CoachSupportRoute extends GoRouteData with $CoachSupportRoute {
  const CoachSupportRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SupportScreen();
}

class CoachSecurityRoute extends GoRouteData with $CoachSecurityRoute {
  const CoachSecurityRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) => SecurityScreen();
}

class CoachChangePasswordRoute extends GoRouteData
    with $CoachChangePasswordRoute {
  const CoachChangePasswordRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => ChangePasswordBloc(userRepository: sl()),
      child: const ChangePasswordScreen(),
    );
  }
}

class CoachVerificationRoute extends GoRouteData with $CoachVerificationRoute {
  const CoachVerificationRoute();
  static final $parentNavigatorKey = coachAppNavigatorKey;
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => CoachVerificationBloc(
        coachVerificationRepo: sl(),
        filePickerService: sl(),
        fileUploadDatasource: sl(),
      ),
      child: const CoachVerificationScreen(),
    );
  }
}
