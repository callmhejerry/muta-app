import 'package:muta_app/core/enums/state_status.dart';

import '../../data/dto/order_price_response_dto.dart';

class CurrentOrderPriceState {
  final OrderPriceResponseDto? currentOrderPrice;
  final StateStatus stateStatus;

  CurrentOrderPriceState({
    required this.currentOrderPrice,
    this.stateStatus = .initial,
  });

  CurrentOrderPriceState copyWith({
    OrderPriceResponseDto? currentOrderPrice,
    StateStatus? stateStatus,
  }) {
    return CurrentOrderPriceState(
      currentOrderPrice: currentOrderPrice ?? this.currentOrderPrice,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
