import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:muta_app/core/observability/sentry_init.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/features/muta_store/data/datasource/orders/delivery_address_local_datasource.dart';

import 'package:muta_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/features/shared/service/notification_service.dart';
import 'package:muta_app/firebase_options.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/muta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> main() async {
  final transaction = Sentry.startTransaction('app-startup', 'startup');

  await SentryFlutter.init(
    (options) async {
      WidgetsBinding widgetsBinding =
          SentryWidgetsFlutterBinding.ensureInitialized();
      FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: HydratedStorageDirectory(
          (await getTemporaryDirectory()).path,
        ),
      );
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      setupLocator();
      await Future.wait([
        OnboardingViewModel.getFirstTimeUser(),
        AppConfig.getUserType(),
        sl<DeliveryAddressLocalDatasource>().getDeliveryAddress(),
      ]);

      NotificationService.initialize();

      await initSentry(options);
    },
    appRunner: () => runApp(
      SentryWidget(
        child: BlocProvider(
          lazy: false,
          create: (context) {
            return AuthBloc(authRepository: sl());
          },
          child: MutaApp(startupTransaction: transaction as ISentrySpan?),
        ),
      ),
    ),
  );
}
