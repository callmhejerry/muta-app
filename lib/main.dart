import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/firebase_options.dart';
import 'package:muta_app/locator.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:muta_app/muta.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setupLocator();
  await OnboardingViewModel.getFirstTimeUser();
  await AppConfig.getUserType();
  // FlutterNativeSplash.remove();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (context) {
            return AuthBloc(authRepository: sl());
          },
        ),
        BlocProvider(
          create: (context) {
            return HealthNuggetBloc(
              healthNuggetRepository: sl(),
            );
          },
        ),
        BlocProvider(
          create: (context) {
            return WeeklyChallengeBloc(challengeRepository: sl());
          },
        ),
        BlocProvider(
          create: (context) {
            return DailyChallengeBloc(challengeRepository: sl());
          },
        ),
      ],
      child: const MutaApp(),
    ),
  );
}
