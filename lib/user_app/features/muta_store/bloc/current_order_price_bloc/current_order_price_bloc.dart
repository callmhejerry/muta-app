import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/muta_store/data/respository/orders_repository.dart';

import 'current_order_price_state.dart';

class CurrentOrderPriceBloc extends Cubit<CurrentOrderPriceState> {
  OrdersRepository ordersRepository;

  CurrentOrderPriceBloc({required this.ordersRepository})
    : super(CurrentOrderPriceState(currentOrderPrice: null));

  Future<void> getCurrentOrderPrice() async {
    if (state.stateStatus == .loading) return;
    try {
      emit(state.copyWith(stateStatus: .loading));
      final response = await ordersRepository.getCurrentOrderPrice();
      emit(state.copyWith(currentOrderPrice: response, stateStatus: .success));
    } catch (e, s) {
      emit(state.copyWith(stateStatus: .error));
      showErrorMessage(e.toString(), stackTrace: s, error: e);
    }
  }
}
