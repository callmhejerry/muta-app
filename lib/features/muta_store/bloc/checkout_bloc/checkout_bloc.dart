import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/muta_store/bloc/checkout_bloc/checkout_bloc_state.dart';
import 'package:muta_app/features/muta_store/data/respository/orders_repository.dart';
// import 'package:paystack_flutter_sdk/paystack_flutter_sdk.dart';

class CheckoutBloc extends Cubit<CheckoutBlocState> {
  OrdersRepository repository;
  // Paystack paystack = Paystack();
  CheckoutBloc({required this.repository})
    : super(
        CheckoutBlocState(
          error: null,
          paymentInfo: null,
          errorMessage: null,
          paymentMethod: null,
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> placeOrder({
    required String fullName,
    required String address,
    required String phoneNumber,
    required String region,
    required String city,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final response = await repository.createOrder(
        paymentMethod: 'paystack',
        fullName: fullName,
        address: address,
        phoneNumber: phoneNumber,
        city: city,
        region: region,
      );
      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          paymentInfo: response.paymentInfo,
        ),
      );
      // final publicKey = String.fromEnvironment(
      //   "PAYSTACK_PUB_KEY",
      //   defaultValue: "pk_test_16d87474868d34c1067978c800613f2696a1559a",
      // );
      // final success = await paystack.initialize(publicKey, kDebugMode);
      // if (success) {
      //   try {
      //     final paymentResponse = await paystack.launch(
      //       response.paymentInfo.accessCode,
      //     );
      //   } catch (e) {
      //     showErrorMessage(e.toString(), title: "Failed to make payments");
      //   }
      // } else {
      //   showErrorMessage("Failed to initialize paystack");
      // }
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: 'Failed to place order',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          stateStatus: StateStatus.error,
        ),
      );
    }
  }
}
