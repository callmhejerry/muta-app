import 'package:mocktail/mocktail.dart';
import 'package:muta_app/core/enums/auth_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/subscription/data/models/coupon_balance_response_dto.dart';
import 'package:muta_app/user_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

import 'package:muta_app/shared_features/authentication/domain/repositories/auth_repository.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/shared_features/shared/service/push_notification_service.dart';
import 'package:muta_app/shared_features/calls/domain/repositories/i_call_repository.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/shared_features/forum/data/repository/forum_repository.dart';
import 'package:muta_app/user_app/features/user_profile/data/notfication_reminder/notification_reminder_local_datasource.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/product_repository.dart';
import 'test_locator.dart';

void setupDefaultMocks() {
  final healthRepo = testSl<IHealthNuggetRepository>();
  when(
    () => healthRepo.getHealthNugget(),
  ).thenAnswer((_) async => HealthNuggetEntity.sample);
  when(() => healthRepo.healthNuggetStream).thenAnswer((_) => Stream.empty());

  final challengeRepo = testSl<IChallengeRepository>();
  when(
    () => challengeRepo.getDailyChallengeEntity(),
  ).thenAnswer((_) async => DailyChallengeEntity.sample);
  when(
    () => challengeRepo.getWeeklyChallengeEntity(),
  ).thenAnswer((_) async => WeeklyChallengeEntity.sample);

  final dietRepo = testSl<IDietRepository>();
  when(
    () => dietRepo.getRecommendedDietPlans(
      page: any(named: 'page'),
      limit: any(named: 'limit'),
    ),
  ).thenAnswer((_) async => DietPlanEntity.sampleLists);
  when(
    () => dietRepo.getActiveDietPlans(
      page: any(named: 'page'),
      limit: any(named: 'limit'),
    ),
  ).thenAnswer((_) async => []);

  final workoutRepo = testSl<IWorkoutPlanRepository>();
  when(
    () => workoutRepo.getPopularWorkoutPlans(
      limit: any(named: 'limit'),
      page: any(named: 'page'),
    ),
  ).thenAnswer((_) async => [WorkoutPlanEntity.sample]);
  when(
    () => workoutRepo.getRecommendedWorkoutPlans(
      limit: any(named: 'limit'),
      page: any(named: 'page'),
    ),
  ).thenAnswer((_) async => [WorkoutPlanEntity.sample]);
  when(
    () => workoutRepo.getActiveWorkoutPlans(
      limit: any(named: 'limit'),
      page: any(named: 'page'),
    ),
  ).thenAnswer((_) async => []);

  final subRepo = testSl<ISubscriptionRepository>();
  when(() => subRepo.getCouponBalance()).thenAnswer(
    (_) async => CouponBalanceResponseDTO(
      userId: "1",
      balance: 5000,
      createdAt: null,
      updatedAt: null,
    ),
  );

  final authRepo = testSl<IAuthRepository>();
  when(
    () => authRepo.onStateChanged,
  ).thenAnswer((_) => Stream.value((AuthState.authenticated, 'token')));
  when(() => authRepo.loadAuthKey()).thenAnswer((_) async => 'token');
  when(() => authRepo.getUser()).thenAnswer((_) async => '1');

  final userRepo = testSl<IUserRepository>();
  when(() => userRepo.userStream).thenAnswer((_) => Stream.empty());
  final sampleUser = UserEntity.fromJson({
    'id': '1',
    'firstName': 'Test',
    'lastName': 'User',
    'email': 'test@test.com',
    'phoneNumber': '1234567890',
    'image': null,
    'isVerified': true,
    'isRegistrationComplete': true,
    'userType': 'user',
    'profileEntity': {
      'runtimeType': 'userProfile',
      'age': '25',
      'fitnessGoal': ['Lose weight'],
      'fitnessLevel': 'beginner',
      'weight': {'value': 70, 'unit': 'kg'},
      'height': {'value': 175, 'unit': 'cm'},
      'gender': 'male',
      'medicalCondition': 'none',
    },
  });
  when(() => userRepo.user).thenReturn(sampleUser);
  when(
    () => userRepo.getAccount(forceRefresh: any(named: 'forceRefresh')),
  ).thenAnswer((_) async => sampleUser);

  final analysisRepo = testSl<IAnalysisrepository>();
  when(() => analysisRepo.getSleepData()).thenAnswer((_) async => []);
  when(() => analysisRepo.getBmi()).thenAnswer((_) async => 22.0);
  when(() => analysisRepo.getCurrentWeight()).thenAnswer((_) async => 70.0);
  when(() => analysisRepo.getWeightLoss()).thenAnswer((_) async => 5.0);
  when(
    () => analysisRepo.getWeightImprovementTips(),
  ).thenAnswer((_) async => ["Drink water"]);

  final pushService = testSl<PushNotificationService>();
  when(() => pushService.initialize()).thenAnswer((_) => Future.value());

  final callRepo = testSl<ICallRepository>();
  when(() => callRepo.onCallUpdate).thenAnswer((_) => Stream.empty());
  when(() => callRepo.getCallHistory()).thenAnswer((_) async => []);
  when(
    () => callRepo.getMissedCalls(callType: any(named: 'callType')),
  ).thenAnswer((_) async => []);
  when(() => callRepo.getAllScheduledCalls()).thenAnswer((_) async => []);

  final webSocketClient = testSl<WebSocketClient>();
  when(() => webSocketClient.isConnected).thenReturn(true);
  when(
    () => webSocketClient.websocketConnectionStateStream,
  ).thenAnswer((_) => Stream.empty());
  when(
    () => webSocketClient.receiveMessageStream,
  ).thenAnswer((_) => Stream.empty());
  when(
    () => webSocketClient.connect(
      url: any(named: 'url'),
      token: any(named: 'token'),
      userId: any(named: 'userId'),
    ),
  ).thenAnswer((_) async {});

  final notificationReminderDs = testSl<NotificationReminderLocalDatasource>();
  when(
    () => notificationReminderDs.getWaterReminder(),
  ).thenAnswer((_) async => null);
  when(
    () => notificationReminderDs.getSleepReminder(),
  ).thenAnswer((_) async => null);
  when(
    () => notificationReminderDs.getPushNotificationSetting(),
  ).thenAnswer((_) async => true);
  when(
    () => notificationReminderDs.getSoundNotificationSetting(),
  ).thenAnswer((_) async => true);
  when(
    () => notificationReminderDs.hasSetInitialNotificationSetting(),
  ).thenAnswer((_) async => true);

  final forumRepo = testSl<ForumRepository>();
  when(() => forumRepo.likeMessageStream).thenAnswer((_) => Stream.empty());
  when(() => forumRepo.messageUpdatesStream).thenAnswer((_) => Stream.empty());

  final orderRepo = testSl<OrdersRepository>();
  when(() => orderRepo.getOrders()).thenAnswer((_) async => []);

  final productRepo = testSl<ProductRepository>();
  when(
    () => productRepo.getAllProducts(
      limit: any(named: 'limit'),
      page: any(named: 'page'),
    ),
  ).thenAnswer((_) async => []);
  when(() => productRepo.getProductCategories()).thenAnswer((_) async => []);
}
