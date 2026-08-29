import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/network_binding.dart';
import 'package:muta_app/client/web_socket_client.dart' show WebSocketClient;
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc_state.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_auth_stream_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_user_auth_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/logout_usecase.dart';
import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/shared_features/shared/service/push_notification_service.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

class AuthBloc extends Cubit<AuthBlocState> {
  final GetAuthStreamUseCase getAuthStreamUseCase;
  final GetUserAuthUseCase getUserAuthUseCase;
  final LogoutUseCase logoutUseCase;

  late StreamSubscription _authStreamSubscription;

  AuthBloc({
    required this.getAuthStreamUseCase,
    required this.getUserAuthUseCase,
    required this.logoutUseCase,
  }) : super(const AuthBlocState(authState: AuthState.unknown, token: null)) {
    _authStreamSubscription = getAuthStreamUseCase().listen((authState) {
      emit(state.copyWith(authState: authState.$1, token: authState.$2));

      if (authState.$1 == AuthState.authenticated) {
        sl.get<PushNotificationService>().initialize();
        if (authState.$2 != null) {
          final user = sl.get<IUserRepository>().user;
          if (user != null) {
            sl<WebSocketClient>().connect(
              token: authState.$2!,
              userId: user.id,
              url: AppConfig.baseUrl,
            );
            NetworkBinding.start(sl<WebSocketClient>());
          }
        }
      }
    });

    if (!OnboardingViewModel.isFirstTimeUser) {
      getUserAuthUseCase();
    } else {
      emit(state.copyWith(authState: AuthState.unauthenticated, token: null));
    }
  }

  void setDeepLink(String? path) {
    debugPrint('Setting deep link: $path');
    emit(state.copyWith(deepLink: path, hasProcessedDeepLink: false));
  }

  void clearDeepLink() {
    debugPrint('Clearing deep link');
    emit(state.copyWith(deepLink: null, hasProcessedDeepLink: false));
  }

  void markDeepLinkProcessed() {
    debugPrint('Marking deep link as processed');
    emit(state.copyWith(hasProcessedDeepLink: true));
  }

  void logout() {
    logoutUseCase();
    emit(state.copyWith(authState: AuthState.unauthenticated, token: null));
  }

  @override
  Future<void> close() {
    _authStreamSubscription.cancel();
    return super.close();
  }
}
