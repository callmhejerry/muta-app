import 'package:get_it/get_it.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_auth_stream_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/get_user_auth_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/logout_usecase.dart';
import 'package:muta_app/shared_features/calls/data/service/agora_service.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/shared_features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_dashboard_repo.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_guidance_repository.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_verification.dart';
import 'package:muta_app/shared_features/customer_support/domain/customer_support_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/cart_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/product_repository.dart';
import 'package:muta_app/shared_features/notification/domain/repository/i_notification_repository.dart';
import 'package:muta_app/shared_features/shared/service/loader_service.dart';
import 'package:muta_app/shared_features/shared/service/push_notification_service.dart';
import 'package:muta_app/shared_features/shared/service/remote_config_service.dart';
import 'package:muta_app/user_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/user_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';
import 'mock_repositories.dart';

final testSl = GetIt.instance;

void setupTestLocator() {
  testSl.allowReassignment = true;
  testSl.registerLazySingleton<IAuthRepository>(() => MockAuthRepository());
  testSl.registerLazySingleton(() => GetAuthStreamUseCase(testSl()));
  testSl.registerLazySingleton(() => GetUserAuthUseCase(testSl()));
  testSl.registerLazySingleton(() => LogoutUseCase(testSl()));
  testSl.registerLazySingleton<CartRepository>(() => MockCartRepository());
  testSl.registerLazySingleton<CoachGuidanceRepository>(
    () => MockCoachGuidanceRepository(),
  );
  testSl.registerLazySingleton<CustomerSupportRepository>(
    () => MockCustomerSupportRepository(),
  );
  testSl.registerLazySingleton<ForumRepository>(() => MockForumRepository());
  testSl.registerLazySingleton<IHealthNuggetRepository>(
    () => MockIHealthNuggetRepository(),
  );
  testSl.registerLazySingleton<ICallRepository>(() => MockICallRepository());
  testSl.registerLazySingleton<IChatRepository>(() => MockIChatRepository());
  testSl.registerLazySingleton<ICoachDashboardRepository>(
    () => MockICoachDashboardRepository(),
  );
  testSl.registerLazySingleton<ICoachVerificationRepo>(
    () => MockICoachVerificationRepo(),
  );
  testSl.registerLazySingleton<IDietRepository>(() => MockIDietRepository());
  testSl.registerLazySingleton<INotificationRepository>(
    () => MockINotificationRepository(),
  );
  testSl.registerLazySingleton<ISubscriptionRepository>(
    () => MockISubscriptionRepository(),
  );
  testSl.registerLazySingleton<IWorkoutPlanRepository>(
    () => MockIWorkoutPlanRepository(),
  );
  testSl.registerLazySingleton<OrdersRepository>(() => MockOrdersRepository());
  testSl.registerLazySingleton<ProductRepository>(
    () => MockProductRepository(),
  );
  testSl.registerLazySingleton<IUserRepository>(() => MockUserRepository());
  testSl.registerLazySingleton<IChallengeRepository>(
    () => MockIChallengeRepository(),
  );
  testSl.registerLazySingleton<IHealthNuggetRepository>(
    () => MockIHealthNuggetRepository(),
  );
  testSl.registerLazySingleton<IAnalysisrepository>(
    () => MockIAnalysisrepository(),
  );
  testSl.registerLazySingleton<PushNotificationService>(
    () => MockPushNotificationService(),
  );
  testSl.registerLazySingleton<CallNotificationService>(
    () => MockCallNotificationService(),
  );
  testSl.registerLazySingleton<AuthKeyManager>(() => MockAuthKeyManager());
  testSl.registerLazySingleton<RemoteConfigService>(
    () => MockRemoteConfigService(),
  );
  testSl.registerLazySingleton<LoaderService>(() => MockLoaderService());
  testSl.registerLazySingleton<AgoraService>(() => MockAgoraService());
  testSl.registerLazySingleton<WebSocketClient>(() => MockWebSocketClient());
  testSl.registerLazySingleton<NotificationReminderLocalDatasource>(
    () => MockNotificationReminderLocalDatasource(),
  );
}
