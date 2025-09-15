import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

abstract interface class ISubscriptionRepository {
  Future<SubscriptionPlanEntity> getSubscriptionPlans();
  Future<dynamic> giftUser({required String email});
  Future<ActiveSubscriptoinPlanEntity> getActiveSubscription();
  Future<bool> cancelSubscription({String? reason});
  Future<bool> subscribe({
    required SubscriptionCategoryEntity subscriptionCategory,
  });
}
