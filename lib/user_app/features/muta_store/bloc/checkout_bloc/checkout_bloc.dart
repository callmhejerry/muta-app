import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/muta_store/bloc/checkout_bloc/checkout_bloc_state.dart';
import 'package:muta_app/user_app/features/muta_store/data/datasource/orders/delivery_address_local_datasource.dart';
import 'package:muta_app/user_app/features/muta_store/data/dto/delivery_address_info.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/orders_repository.dart';
// import 'package:paystack_flutter_sdk/paystack_flutter_sdk.dart';

class CheckoutBloc extends Cubit<CheckoutBlocState> {
  final OrdersRepository repository;
  final DeliveryAddressLocalDatasource deliveryAddressLocalDatasource;

  CheckoutBloc({
    required this.repository,
    required this.deliveryAddressLocalDatasource,
  }) : super(
         CheckoutBlocState(
           error: null,
           paymentInfo: null,
           errorMessage: null,
           paymentMethod: null,
           stateStatus: StateStatus.initial,
           deliveryAddressInfo:
               deliveryAddressLocalDatasource.cachedDeliveryAddress,
         ),
       ) {
    if (state.deliveryAddressInfo == null) {
      loadDeliveryAddress();
    }
  }

  Future<void> loadDeliveryAddress() async {
    try {
      final deliveryAddressInfo = await deliveryAddressLocalDatasource
          .getDeliveryAddress();
      emit(state.copyWith(deliveryAddressInfo: deliveryAddressInfo));
    } catch (_, _) {}
  }

  Future<void> placeOrder({
    required String? orderId,
    required String fullName,
    required String address,
    required String phoneNumber,
    required String region,
    required String city,
    required String? deliveryNote,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      final deliveryInfo = DeliveryAddressInfo(
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        region: region,
        city: city,
      );

      emit(state.copyWith(stateStatus: StateStatus.loading));
      final response = await repository.createOrder(
        orderId: orderId,
        deliveryNote: deliveryNote,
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
      deliveryAddressLocalDatasource.saveDeliveryAddress(deliveryInfo);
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
