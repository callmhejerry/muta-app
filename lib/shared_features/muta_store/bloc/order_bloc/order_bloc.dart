import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/muta_store/bloc/order_bloc/order_bloc_state.dart';
import 'package:muta_app/shared_features/muta_store/data/respository/orders_repository.dart';
import 'package:muta_app/shared_features/muta_store/entities/order_entity.dart';

class OrderBloc extends Cubit<OrderBlocState> {
  final OrdersRepository repository;

  OrderBloc({required this.repository})
    : super(
        OrderBlocState(
          error: null,
          errorMessage: null,
          orderItems: [],
          stateStatus: StateStatus.initial,
          hasMore: false,
        ),
      );

  Future<void> getOrders({bool showError = true}) async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final orders = await repository.getOrders();
      emit(
        state.copyWith(
          stateStatus: orders.isEmpty ? StateStatus.empty : StateStatus.success,
          orderItems: orders,
          hasMore: orders.isNotEmpty,
        ),
      );
    } catch (e, stackTrace) {
      if (showError) {
        showErrorMessage(
          e.toString(),
          title: "Failed to get orders",
          error: e,
          stackTrace: stackTrace,
        );
      }

      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          stateStatus: .error,
        ),
      );
    }
  }

  void sortOrderByPrice({required SortOrder sortOrder}) {
    final orders = List<OrderEntity>.from(state.orderItems);
    orders.sort((a, b) {
      if (sortOrder == SortOrder.asc) {
        return a.totalAmount.compareTo(b.totalAmount);
      }
      return b.totalAmount.compareTo(a.totalAmount);
    });
    emit(state.copyWith(orderItems: orders));
  }

  void sortOrderByRating({required SortOrder sortOrder}) {
    final orders = List<OrderEntity>.from(state.orderItems);
    orders.sort((a, b) {
      final aRatings = a.items.fold<num>(
        0,
        (a, b) => a + b.productEntity.productDetailsEntity.ratings,
      );
      final bRatings = b.items.fold<num>(
        0,
        (a, b) => a + b.productEntity.productDetailsEntity.ratings,
      );
      if (sortOrder == SortOrder.asc) {
        return aRatings.compareTo(bRatings);
      }
      return bRatings.compareTo(aRatings);
    });

    emit(state.copyWith(orderItems: orders));
  }

  Future<bool> cancelOrder({required String orderId}) async {
    try {
      await repository.cancelOrder(orderId: orderId);
      showSuccessMessage("Order cancelled");
      // refresh so the order shows as Cancelled
      getOrders(showError: false);
      return true;
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to cancel order",
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }
}
