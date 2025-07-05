import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/features/authentication/model/repository/auth_repository.dart';
import 'package:muta_app/features/authentication/screens/welcome_screen.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/router.dart';

class AuthBloc extends Cubit<AuthBlocState> {
  final AuthRepository authRepository;

  late StreamSubscription _authStreamSubscription;

  AuthBloc({required this.authRepository})
    : super(AuthBlocState(authState: AuthState.unknown)) {
    _authStreamSubscription = authRepository.onStateChanged.listen((authState) {
      emit(state.copyWith(authState: authState));
      FlutterNativeSplash.remove();
      if (authState == AuthState.unauthenticated) {
        AppRouter.router.goNamed(WelcomeScreen.name);
      } else if (authState == AuthState.authenticated) {
        switch (AppConfig.userType) {
          case UserType.coach:
            AppRouter.router.goNamed(CoachOverviewScreen.name);
            break;
          case UserType.user:
            AppRouter.router.goNamed(HomeScreen.name);
            break;
        }
      }
    });
    authRepository.getUser();
  }

  void logout() {
    emit(state.copyWith(authState: AuthState.unauthenticated));
    AppRouter.router.goNamed(WelcomeScreen.name);
  }

  @override
  Future<void> close() {
    _authStreamSubscription.cancel();
    return super.close();
  }
}
