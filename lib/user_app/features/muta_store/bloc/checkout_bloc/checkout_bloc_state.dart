import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/delivery_address_info.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/place_order_response_dto.dart';

enum PaymentMethod { paystack, payOnDelivery }

class CheckoutBlocState {
  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;
  final PaymentMethod? paymentMethod;
  final PaymentInfo? paymentInfo;
  final DeliveryAddressInfo? deliveryAddressInfo;

  CheckoutBlocState({
    required this.error,
    required this.errorMessage,
    required this.paymentMethod,
    required this.paymentInfo,
    required this.stateStatus,
    this.deliveryAddressInfo,
  });

  CheckoutBlocState copyWith({
    StateStatus? stateStatus,
    dynamic error,
    String? errorMessage,
    PaymentMethod? paymentMethod,
    PaymentInfo? paymentInfo,
    DeliveryAddressInfo? deliveryAddressInfo,
  }) {
    return CheckoutBlocState(
      deliveryAddressInfo: deliveryAddressInfo ?? this.deliveryAddressInfo,
      paymentInfo: paymentInfo ?? this.paymentInfo,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
