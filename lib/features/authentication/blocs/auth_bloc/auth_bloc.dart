import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:muta_app/client/network_binding.dart';
import 'package:muta_app/client/web_socket_client.dart' show WebSocketClient;
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/features/shared/service/push_notification_service.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router/router.dart';

import 'package:muta_app/router/user_shell_route.dart';
import 'package:muta_app/router/coach_shell_route.dart';
import 'package:muta_app/features/authentication/presentation/auth_routes.dart';

class AuthBloc extends Cubit<AuthBlocState> {
  final AuthRepository authRepository;

  late StreamSubscription _authStreamSubscription;

  AuthBloc({required this.authRepository})
    : super(AuthBlocState(authState: AuthState.unknown, token: null)) {
    _authStreamSubscription = authRepository.onStateChanged.listen((authState) {
      emit(state.copyWith(authState: authState.$1, token: authState.$2));

      if (authState.$1 == AuthState.unauthenticated) {
        const WelcomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
      } else if (authState.$1 == AuthState.authenticated) {
        sl.get<PushNotificationService>().initialize();
        if (authState.$2 != null) {
          // authRepository.setAuthKey(authState.$2!);
          final user = sl.get<UserRepository>().user;
          if (user != null) {
            sl<WebSocketClient>().connect(
              token: authState.$2!,
              userId: user.id,
              url: AppConfig.baseUrl,
            );
            NetworkBinding.start(sl<WebSocketClient>());
          }
        }
        switch (AppConfig.userType) {
          case UserType.coach:
            const CoachOverviewRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
            break;
          case UserType.user:
            const HomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
            break;
        }
      }
      FlutterNativeSplash.remove();
    });
    if (!OnboardingViewModel.isFirstTimeUser) {
      authRepository.getUser();
    } else {
      FlutterNativeSplash.remove();
    }
  }

  void logout() {
    emit(state.copyWith(authState: AuthState.unauthenticated, token: null));
    const WelcomeRoute().go(AppRouter.router.routerDelegate.navigatorKey.currentContext!);
  }

  @override
  Future<void> close() {
    _authStreamSubscription.cancel();
    return super.close();
  }
}
