import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/theme/app_theme.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/locator.dart';

import 'package:muta_app/router/router.dart';
import 'package:muta_app/shared/bloc_providers.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:toastification/toastification.dart';

class MutaApp extends StatefulWidget {
  final ISentrySpan? startupTransaction;
  const MutaApp({super.key, this.startupTransaction});

  @override
  State<MutaApp> createState() => _MutaAppState();
}

class _MutaAppState extends State<MutaApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    CallNotificationService.init();
    AppRouter.setupRouter(context.read<AuthBloc>());
    widget.startupTransaction?.finish(status: const SpanStatus.ok());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // getDailyAndWeeklyChallenge();
        sl.get<WebSocketClient>().reconnect();
        CallNotificationService.handleCallOpenApp();
        break;
      default:
    }
  }

  void getDailyAndWeeklyChallenge() {
    final authState = context.read<AuthBloc>().state.authState;
    if (authState == AuthState.authenticated) {
      if (AppConfig.userType == UserType.user) {
        final WeeklyChallengeBloc weeklyChallengeBloc = context
            .read<WeeklyChallengeBloc>();
        final DailyChallengeBloc dailyChallengeBloc = context
            .read<DailyChallengeBloc>();
        weeklyChallengeBloc.getWeeklyChallenge();
        dailyChallengeBloc.getDailyChallenge();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authBloc = context.watch<AuthBloc>();
    final authToken = authBloc.state.token ?? '';
    return MultiBlocProvider(
      key: ValueKey(authToken),
      providers: blocProviders,
      child: ToastificationWrapper(
        config: ToastificationConfig(),
        child: MaterialApp.router(
          routerConfig: AppRouter.router,
          theme: AppTheme.defaultTheme,
          title: 'MutaFit',
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
