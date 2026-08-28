import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/customer_support/data/customer_support_model.dart';

class CustomerSupportState {
  final StateStatus stateStatus;
  final CustomerSupportModel? customerSupportModel;
  final String? errorMessage;

  CustomerSupportState({
    this.stateStatus = StateStatus.initial,
    this.customerSupportModel,
    this.errorMessage,
  });

  CustomerSupportState copyWith({
    StateStatus? stateStatus,
    CustomerSupportModel? customerSupportModel,
    String? errorMessage,
  }) {
    return CustomerSupportState(
      stateStatus: stateStatus ?? this.stateStatus,
      customerSupportModel: customerSupportModel ?? this.customerSupportModel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
