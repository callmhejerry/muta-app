import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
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
      ],
      child: const MutaApp(),
    ),
  );
}
