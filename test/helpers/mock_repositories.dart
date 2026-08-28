import 'package:mocktail/mocktail.dart';
import 'package:muta_app/shared_features/shared/service/push_notification_service.dart';
import 'package:muta_app/shared_features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/core/utils/auth_key_manager.dart';
import 'package:muta_app/shared_features/shared/service/remote_config_service.dart';
import 'package:muta_app/shared_features/shared/service/loader_service.dart';
import 'package:muta_app/shared_features/calls/data/service/agora_service.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/user_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/user_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';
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
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

class MockAuthRepository extends Mock implements IAuthRepository {}

class MockCartRepository extends Mock implements CartRepository {}

class MockIChallengeRepository extends Mock implements IChallengeRepository {}

class MockCoachGuidanceRepository extends Mock
    implements CoachGuidanceRepository {}

class MockCustomerSupportRepository extends Mock
    implements CustomerSupportRepository {}

class MockForumRepository extends Mock implements ForumRepository {}

class MockIHealthNuggetRepository extends Mock
    implements IHealthNuggetRepository {}

class MockICallRepository extends Mock implements ICallRepository {}

class MockIChatRepository extends Mock implements IChatRepository {}

class MockICoachDashboardRepository extends Mock
    implements ICoachDashboardRepository {}

class MockICoachVerificationRepo extends Mock
    implements ICoachVerificationRepo {}

class MockIDietRepository extends Mock implements IDietRepository {}

class MockINotificationRepository extends Mock
    implements INotificationRepository {}

class MockISubscriptionRepository extends Mock
    implements ISubscriptionRepository {}

class MockIWorkoutPlanRepository extends Mock
    implements IWorkoutPlanRepository {}

class MockOrdersRepository extends Mock implements OrdersRepository {}

class MockProductRepository extends Mock implements ProductRepository {}

class MockUserRepository extends Mock implements IUserRepository {}

class MockIAnalysisrepository extends Mock implements IAnalysisrepository {}

class MockPushNotificationService extends Mock
    implements PushNotificationService {}

class MockCallNotificationService extends Mock
    implements CallNotificationService {}

class MockAuthKeyManager extends Mock implements AuthKeyManager {}

class MockRemoteConfigService extends Mock implements RemoteConfigService {}

class MockLoaderService extends Mock implements LoaderService {}

class MockAgoraService extends Mock implements AgoraService {}

class MockWebSocketClient extends Mock implements WebSocketClient {}

class MockNotificationReminderLocalDatasource extends Mock
    implements NotificationReminderLocalDatasource {}
