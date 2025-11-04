import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';

class ManageSubscriptionBlocState {
  final StateStatus stateStatus;
  final StateStatus cancelSubscriptionStatus;
  final ActiveSubscriptoinPlanEntity? activeSubscriptionPlanEntity;

  final dynamic error;
  final String? errorMessage;

  ManageSubscriptionBlocState({
    required this.stateStatus,
    required this.cancelSubscriptionStatus,
    required this.activeSubscriptionPlanEntity,
    required this.error,
    required this.errorMessage,
  });

  ManageSubscriptionBlocState copyWith({
    StateStatus? stateStatus,
    ActiveSubscriptoinPlanEntity? activeSubscriptionPlanEntity,
    StateStatus? cancelSubscriptionStatus,
    dynamic error,
    String? errorMessage,
  }) {
    return ManageSubscriptionBlocState(
      error: error,
      errorMessage: errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      cancelSubscriptionStatus:
          cancelSubscriptionStatus ?? this.cancelSubscriptionStatus,
      activeSubscriptionPlanEntity:
          activeSubscriptionPlanEntity ?? this.activeSubscriptionPlanEntity,
    );
  }
}
