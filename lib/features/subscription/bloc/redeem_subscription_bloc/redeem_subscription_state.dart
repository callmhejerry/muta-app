import 'package:muta_app/core/enums/state_status.dart';

class RedeemSubscriptionState {
  final StateStatus stateStatus;
  final dynamic error;

  RedeemSubscriptionState({required this.error, required this.stateStatus});

  RedeemSubscriptionState copyWith({StateStatus? stateStatus, dynamic error}) {
    return RedeemSubscriptionState(
      error: error ?? this.error,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
