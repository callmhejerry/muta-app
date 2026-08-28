import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/muta_store/entities/order_entity.dart';

class OrderBlocState {
  final List<OrderEntity> orderItems;
  final StateStatus stateStatus;
  final String? errorMessage;
  final dynamic error;
  final bool hasMore;

  OrderBlocState({
    required this.error,
    required this.errorMessage,
    required this.hasMore,
    required this.orderItems,
    required this.stateStatus,
  });

  OrderBlocState copyWith({
    List<OrderEntity>? orderItems,
    StateStatus? stateStatus,
    String? errorMessage,
    dynamic error,
    bool? hasMore,
  }) {
    return OrderBlocState(
      error: error ?? this.error,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage ?? this.errorMessage,
      orderItems: orderItems ?? this.orderItems,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
