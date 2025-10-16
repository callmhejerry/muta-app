import 'package:muta_app/core/enums/state_status.dart';

enum PaymentMethod { paystack, payOnDelivery }

class CheckoutBlocState {
  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;
  final PaymentMethod? paymentMethod;

  CheckoutBlocState({
    required this.error,
    required this.errorMessage,
    required this.paymentMethod,
    required this.stateStatus,
  });

  CheckoutBlocState copyWith({
    StateStatus? stateStatus,
    dynamic error,
    String? errorMessage,
    PaymentMethod? paymentMethod,
  }) {
    return CheckoutBlocState(
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
