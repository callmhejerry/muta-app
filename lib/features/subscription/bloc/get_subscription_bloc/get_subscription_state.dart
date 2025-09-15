import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class GetSubscriptionState {
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;
  final SubscriptionPlanEntity? subscriptionPlanEntity;

  GetSubscriptionState({
    required this.error,
    required this.errorMessage,
    required this.stateStatus,
    required this.subscriptionPlanEntity,
  });

  GetSubscriptionState copyWith({
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
    SubscriptionPlanEntity? subscriptionPlanEntity,
  }) {
    return GetSubscriptionState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      stateStatus: stateStatus ?? this.stateStatus,
      subscriptionPlanEntity:
          subscriptionPlanEntity ?? this.subscriptionPlanEntity,
    );
  }
}
