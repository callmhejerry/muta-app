import '../../../../../core/enums/state_status.dart';
import '../../data/models/subscription_stat_response_model.dart';
import '../../entities/active_subscriptoin_plan_entity.dart';

class ManageSubscriptionBlocState {
  final StateStatus stateStatus;
  final StateStatus cancelSubscriptionStatus;
  final StateStatus getSubscriptionStatsStatus;

  final SubscriptionStatResponseModel? subscriptionStatResponseModel;
  final ActiveSubscriptoinPlanEntity? activeSubscriptionPlanEntity;

  final dynamic error;
  final String? errorMessage;
  final String? subscriptionStatsErrorMessage;

  ManageSubscriptionBlocState({
    required this.stateStatus,
    required this.cancelSubscriptionStatus,
    required this.activeSubscriptionPlanEntity,
    required this.error,
    required this.errorMessage,
    required this.getSubscriptionStatsStatus,
    required this.subscriptionStatResponseModel,
    required this.subscriptionStatsErrorMessage,
  });

  ManageSubscriptionBlocState copyWith({
    StateStatus? stateStatus,
    SubscriptionStatResponseModel? subscriptionStatResponseModel,
    StateStatus? getSubscriptionStatsStatus,
    ActiveSubscriptoinPlanEntity? activeSubscriptionPlanEntity,
    StateStatus? cancelSubscriptionStatus,
    dynamic error,
    String? errorMessage,
    String? subscriptionStatsErrorMessage,
    bool clearActiveSubscription = false,
  }) {
    return ManageSubscriptionBlocState(
      subscriptionStatsErrorMessage: subscriptionStatsErrorMessage,
      error: error,
      getSubscriptionStatsStatus:
          getSubscriptionStatsStatus ?? this.getSubscriptionStatsStatus,
      subscriptionStatResponseModel:
          subscriptionStatResponseModel ?? this.subscriptionStatResponseModel,
      errorMessage: errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      cancelSubscriptionStatus:
          cancelSubscriptionStatus ?? this.cancelSubscriptionStatus,
      activeSubscriptionPlanEntity: clearActiveSubscription
          ? null
          : activeSubscriptionPlanEntity ?? this.activeSubscriptionPlanEntity,
    );
  }
}
