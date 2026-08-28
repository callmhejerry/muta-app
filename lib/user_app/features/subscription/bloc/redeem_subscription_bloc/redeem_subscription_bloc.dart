import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';

import '../../data/repository/i_subscription_repository.dart';
import 'redeem_subscription_state.dart';

class RedeemSubscriptionBloc extends Cubit<RedeemSubscriptionState> {
  ISubscriptionRepository subscriptionRepository;
  RedeemSubscriptionBloc({required this.subscriptionRepository})
    : super(
        RedeemSubscriptionState(
          error: null,
          stateStatus: StateStatus.initial,
          couponCode: null,
        ),
      );

  Future<void> redeemSubscription({
    required String redeemCode,
    required String coachId,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(
        state.copyWith(
          stateStatus: StateStatus.loading,
          couponCode: redeemCode,
        ),
      );
      await subscriptionRepository.redeemSubscription(
        redeemCode: redeemCode,
        coachId: coachId,
      );
      emit(state.copyWith(stateStatus: StateStatus.success, couponCode: null));
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Error",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(error: e, stateStatus: StateStatus.error));
    }
  }
}
