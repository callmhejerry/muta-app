import 'package:muta_app/user_app/features/user_profile/data/repositories/user_repository_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/user_app/features/analysis/data/datasource/analysis_datasource.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/analysis_repository.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/shared_features/authentication/data/datasources/auth_datasource.dart';
import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';
import 'package:muta_app/shared_features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/login_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/register_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/verify_otp_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/logout_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_auth_stream_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_user_auth_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_apple_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/reset_password_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/verify_reset_password_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/delete_account_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/send_verification_email_usecase.dart';
import 'package:muta_app/shared_features/calls/data/datasource/call_datasource.dart';
import 'package:muta_app/shared_features/calls/data/service/agora_service.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/shared_features/chats/data/chat_datasource.dart';
import 'package:muta_app/shared_features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/shared_features/coach/data/datasources/coach_dashboard_datasource.dart';
import 'package:muta_app/shared_features/coach/data/datasources/coach_guidance_datasource.dart';
import 'package:muta_app/shared_features/coach/data/datasources/coach_verification_datasource.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_dashboard_repo.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_guidance_repository.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_verification.dart';
import 'package:muta_app/shared_features/customer_support/data/customer_support_data_source.dart';
import 'package:muta_app/shared_features/customer_support/domain/customer_support_repository.dart';
import 'package:muta_app/user_app/features/diet/data/datasource/diet_remote_datasource.dart';
import 'package:muta_app/user_app/features/diet/data/repositories/diet_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/shared_features/forum/data/datasource/forum_datasource.dart';
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/user_app/features/home/data/data_source/challenge_datasource/challenge_remote_datasource.dart';
import 'package:muta_app/user_app/features/home/data/data_source/challenge_datasource/local_challenge_datasource.dart';
import 'package:muta_app/user_app/features/home/data/data_source/health_nugget_datasource/health_remote_datasource.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';
import 'package:muta_app/user_app/features/home/data/repositories/challenge_repository.dart';
import 'package:muta_app/user_app/features/home/data/repositories/health_nugget_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/cart/cart_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/orders/delivery_address_local_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/orders/order_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/datasource/products/product_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/cart_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/product_repository.dart';
import 'package:muta_app/shared_features/notification/data/datasource/notification_datasource.dart';
import 'package:muta_app/shared_features/notification/domain/repository/i_notification_repository.dart';
import 'package:muta_app/shared_features/notification/domain/repository/notification_repository.dart';
import 'package:muta_app/shared_features/shared/service/file_upload_datasource.dart';
import 'package:muta_app/shared_features/shared/service/image_service.dart';
import 'package:muta_app/shared_features/shared/service/loader_service.dart';
import 'package:muta_app/shared_features/shared/service/notification_service.dart';
import 'package:muta_app/shared_features/shared/service/push_notification_service.dart';
import 'package:muta_app/user_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/data/datasources/user_local_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/shared_features/shared/service/remote_config_service.dart';
import 'package:muta_app/user_app/features/workout_plans/data/datasource/workout_plan_datasource.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/data/repositories/workout_plan_repository.dart';
import 'package:muta_app/shared_features/shared/service/file_picker_service.dart';
import 'package:muta_app/core/router/router.dart';

import 'user_app/features/subscription/data/datasource/subscription_datasource.dart';
import 'user_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'user_app/features/subscription/data/repository/subscription_repository.dart';

final sl = GetIt.instance;

void setupLocator() {
  registerDataSources();
  registerRepositories();
  registerServices();
}

void registerDataSources() {
  sl.registerLazySingleton<AppClient>(() => AppClient());
  sl.registerLazySingleton<WebSocketClient>(() => WebSocketClient.I);

  sl.registerLazySingleton<AuthDatasource>(
    () => AuthDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<AuthKeyManager>(() => AuthKeyManager());

  sl.registerLazySingleton<UserDatasource>(
    () => UserDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<UserLocalDatasource>(() => UserLocalDatasource());
  sl.registerLazySingleton<FileUploadDatasource>(
    () => FileUploadDatasource(client: sl()),
  );
  sl.registerLazySingleton<LocalChallengeDatasource>(
    () => LocalChallengeDatasource(),
  );
  sl.registerLazySingleton<HealthNuggetRemoteDatasource>(
    () => HealthNuggetRemoteDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<ChallengeRemoteDatasource>(
    () => ChallengeRemoteDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<DietRemoteDatasource>(
    () => DietRemoteDatasource(appClient: sl()),
  );

  sl.registerLazySingleton<CartDatasource>(
    () => CartDatasource(appClient: sl()),
  );

  sl.registerLazySingleton<ProductDatasource>(
    () => ProductDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<WorkoutPlanDatasource>(
    () => WorkoutPlanDatasource(appClient: sl()),
  );

  sl.registerLazySingleton(() => AnalysisDatasource(appClient: sl()));
  sl.registerLazySingleton<NotificationDatasource>(
    () => NotificationDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<SubscriptionDatasource>(
    () => SubscriptionDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<ForumDatasource>(
    () => ForumDatasource(appClient: sl()),
  );

  sl.registerLazySingleton<OrderDatasource>(
    () => OrderDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<ChatDatasource>(
    () => ChatDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<CallDatasource>(
    () => CallDatasource(appClient: sl(), webSocketClient: sl()),
  );
  sl.registerLazySingleton<CoachVerificationDatasource>(
    () => CoachVerificationDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<CoachDashboardDatasource>(
    () => CoachDashboardDatasource(appClient: sl()),
  );
  sl.registerLazySingleton<CustomerSupportDataSource>(
    () => CustomerSupportDataSource(appClient: sl()),
  );
  sl.registerLazySingleton<NotificationReminderLocalDatasource>(
    () => NotificationReminderLocalDatasource(),
  );

  sl.registerLazySingleton<CoachGuidanceDatasource>(
    () => CoachGuidanceDatasource(appClient: sl()),
  );

  sl.registerLazySingleton(() => DeliveryAddressLocalDatasource());
}

void registerRepositories() {
  sl.registerLazySingleton<IAuthRepository>(
    () => AuthRepositoryImpl(
      authDatasource: sl(),
      authKeyManager: sl(),
      userRepository: sl(),
    ),
  );

  // Auth UseCases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => GetAuthStreamUseCase(sl()));
  sl.registerLazySingleton(() => GetUserAuthUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithAppleUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SendPasswordResetEmailUseCase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => VerifyResetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => DeleteAccountUseCase(sl()));
  sl.registerLazySingleton(() => SendVerificationEmailUseCase(sl()));

  sl.registerLazySingleton<IUserRepository>(
    () => UserRepositoryImpl(
      userDatasource: sl(),
      userLocalDatasource: sl(),
      fileUploadDatasource: sl(),
    ),
  );

  sl.registerLazySingleton<IChallengeRepository>(
    () => ChallengeRepository(
      localChallengeDatasource: sl(),
      remoteChallengeDatasource: sl(),
    ),
    dispose: (param) => param.close(),
  );

  sl.registerLazySingleton<IHealthNuggetRepository>(
    () => HealthNuggetRepository(healthNuggetRemoteDatasource: sl()),
  );

  sl.registerLazySingleton<IDietRepository>(
    () => DietRepository(dietRemoteDatasource: sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepository(productDatasource: sl()),
  );
  sl.registerLazySingleton<ForumRepository>(
    () => ForumRepositoryImpl(forumDatasource: sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepository(cartDatasource: sl()),
  );
  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepository(datasource: sl()),
  );
  sl.registerLazySingleton<IWorkoutPlanRepository>(
    () => WorkoutPlanRepository(workoutPlanDatasource: sl()),
  );

  sl.registerLazySingleton<IAnalysisrepository>(
    () => AnalysisRepository(
      analysisDatasource: sl(),
      dietRemoteDatasource: sl(),
      workoutPlanDatasource: sl(),
      userDatasource: sl(),
    ),
  );

  sl.registerLazySingleton<INotificationRepository>(
    () => NotificationRepository(
      notificationDatasource: sl(),
      userDatasource: sl(),
    ),
  );
  sl.registerLazySingleton<ISubscriptionRepository>(
    () => SubscriptionRepository(subscriptionDatasource: sl()),
  );

  sl.registerLazySingleton<IChatRepository>(
    () => ChatRepository(chatDatasource: sl()),
  );

  sl.registerLazySingleton<ICallRepository>(
    () => CallRepository(callDatasource: sl()),
  );
  sl.registerLazySingleton<ICoachVerificationRepo>(
    () => CoachVerificationRepo(coachVerificationDatasource: sl()),
  );
  sl.registerLazySingleton<ICoachDashboardRepository>(
    () => CoachDashboardRepositoryImpl(dashboardDatasource: sl()),
  );

  sl.registerLazySingleton<CustomerSupportRepository>(
    () => CustomerSupportRepository(dataSource: sl()),
  );

  sl.registerLazySingleton<CoachGuidanceRepository>(
    () => CoachGuidanceRepositoryImpl(coachGuidanceDatasource: sl()),
  );
}

void registerServices() {
  sl.registerLazySingleton<RemoteConfigService>(() => RemoteConfigService());
  sl.registerLazySingleton<ImageService>(() => ImageService());
  sl.registerLazySingleton<FilePickerService>(() => FilePickerServiceImpl());
  sl.registerLazySingleton<NotificationService>(() => NotificationService());
  sl.registerLazySingleton<LoaderService>(
    () => LoaderService(AppRouter.rootNavigatorKey),
  );
  sl.registerLazySingleton<AgoraService>(() => AgoraService());
  sl.registerLazySingleton<CallNotificationService>(
    () => CallNotificationService(),
  );
  sl.registerLazySingleton<PushNotificationService>(
    () => PushNotificationService(userRepository: sl()),
  );
}
