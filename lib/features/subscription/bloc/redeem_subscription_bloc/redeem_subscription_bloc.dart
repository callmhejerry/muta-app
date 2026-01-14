import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/bloc/redeem_subscription_bloc/redeem_subscription_state.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';

class RedeemSubscriptionBloc extends Cubit<RedeemSubscriptionState> {
  ISubscriptionRepository subscriptionRepository;
  RedeemSubscriptionBloc({required this.subscriptionRepository})
    : super(
        RedeemSubscriptionState(error: null, stateStatus: StateStatus.initial),
      );

  Future<void> redeemSubscription({required String redeemCode}) async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      await subscriptionRepository.redeemSubscription(redeemCode: redeemCode);
      emit(state.copyWith(stateStatus: StateStatus.success));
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
