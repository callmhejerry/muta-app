import 'package:muta_app/core/enums/state_status.dart';

class RedeemSubscriptionState {
  final StateStatus stateStatus;
  final String? couponCode;
  final dynamic error;

  RedeemSubscriptionState({
    required this.error,
    required this.stateStatus,
    required this.couponCode,
  });

  RedeemSubscriptionState copyWith({
    StateStatus? stateStatus,
    dynamic error,
    String? couponCode,
  }) {
    return RedeemSubscriptionState(
      error: error ?? this.error,
      stateStatus: stateStatus ?? this.stateStatus,
      couponCode: couponCode ?? couponCode,
    );
  }
}
