import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/subscription/data/models/payment_initialization_response.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

class PaymentSubscriptionState {
  final SubscriptionPlanEntity? selectedSubscriptionPlan;
  final SubscriptionCategoryEntity? selectedSubcriptionEntity;
  final String? selectedCoachId;
  final PaymentInitializationResponse? paymentInitializationResponse;

  final StateStatus stateStatus;

  PaymentSubscriptionState({
    required this.paymentInitializationResponse,
    required this.selectedCoachId,
    required this.selectedSubcriptionEntity,
    required this.selectedSubscriptionPlan,
    required this.stateStatus,
  });

  PaymentSubscriptionState copyWith({
    SubscriptionPlanEntity? selectedSubscriptionPlan,
    SubscriptionCategoryEntity? selectedSubcriptionEntity,
    String? selectedCoachId,
    PaymentInitializationResponse? paymentInitializationResponse,
    StateStatus? stateStatus,
  }) {
    return PaymentSubscriptionState(
      paymentInitializationResponse:
          paymentInitializationResponse ?? this.paymentInitializationResponse,
      selectedCoachId: selectedCoachId ?? this.selectedCoachId,
      selectedSubcriptionEntity:
          selectedSubcriptionEntity ?? this.selectedSubcriptionEntity,
      selectedSubscriptionPlan:
          selectedSubscriptionPlan ?? this.selectedSubscriptionPlan,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
