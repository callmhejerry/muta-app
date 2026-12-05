import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/core/theme/app_theme.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/locator.dart';

import 'package:muta_app/core/router/router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:muta_app/core/widgets/responsive_app_frame.dart';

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
    return ToastificationWrapper(
      config: ToastificationConfig(),
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: AppTheme.defaultTheme,
        title: 'MutaFit',
        debugShowCheckedModeBanner: false,
        // #33: consistent layout on phones, tablets and foldables
        builder: (context, child) =>
            ResponsiveAppFrame(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
