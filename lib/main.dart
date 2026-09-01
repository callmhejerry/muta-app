import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:muta_app/core/observability/sentry_init.dart';
import 'package:muta_app/core/router/deep_link_service.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/shared_features/authentication/blocs/auth_bloc/auth_bloc.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/orders/delivery_address_local_datasource.dart';

import 'package:muta_app/shared_features/onboarding/view_model/onboarding_view_model.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';
import 'package:muta_app/firebase_options.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/muta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> main() async {
  final transaction = Sentry.startTransaction('app-startup', 'startup');

  await SentryFlutter.init(
    (options) async {
      SentryWidgetsFlutterBinding.ensureInitialized();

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
    appRunner: () async {
      final authBloc = AuthBloc(
        getAuthStreamUseCase: sl(),
        getUserAuthUseCase: sl(),
        logoutUseCase: sl(),
      );
      final deepLinkService = DeepLinkService(authBloc: authBloc);
      AppRouter.setupRouter(authBloc);
      await deepLinkService.init(AppRouter.router);

      runApp(
        SentryWidget(
          child: BlocProvider(
            lazy: false,
            create: (context) {
              return authBloc;
            },
            child: MutaApp(startupTransaction: transaction as ISentrySpan?),
          ),
        ),
      );
    },
  );
}
