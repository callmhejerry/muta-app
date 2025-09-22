import 'package:muta_app/features/subscription/data/datasource/subscription_datasource.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class SubscriptionRepository implements ISubscriptionRepository {
  SubscriptionDatasource subscriptionDatasource;

  SubscriptionRepository({required this.subscriptionDatasource});

  @override
  Future<bool> cancelSubscription({String? reason}) async {
    return Future.delayed(Duration(seconds: 2), () => true);
  }

  @override
  Future<ActiveSubscriptoinPlanEntity> getActiveSubscription() {
    // TODO: implement getActiveSubscription
    throw UnimplementedError();
  }

  @override
  Future<SubscriptionPlanEntity> getSubscriptionPlans() async {
    final subscriptionPlan = await subscriptionDatasource.getAllPlans();
    return subscriptionPlan.first.toSubscriptionPlanEntity();
  }

  @override
  Future giftUser({required String email}) {
    // TODO: implement giftUser
    throw UnimplementedError();
  }

  @override
  Future<bool> subscribe({
    required SubscriptionCategoryEntity subscriptionCategory,
  }) {
    // TODO: implement subscribe
    throw UnimplementedError();
  }
}
