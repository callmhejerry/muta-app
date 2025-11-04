import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';

import 'manage_subscription_bloc_state.dart';

class ManageSubcriptionBloc extends Cubit<ManageSubscriptionBlocState> {
  ISubscriptionRepository subscriptionRepository;
  ManageSubcriptionBloc({required this.subscriptionRepository})
    : super(
        ManageSubscriptionBlocState(
          activeSubscriptionPlanEntity: null,
          stateStatus: StateStatus.initial,
          cancelSubscriptionStatus: StateStatus.initial,
          error: null,
          errorMessage: null,
        ),
      );

  Future<void> getSubscriptionStatus() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final response = await subscriptionRepository.getActiveSubscription();
      emit(
        state.copyWith(
          activeSubscriptionPlanEntity: response,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          error: e,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> cancelSubscription({required String? reason}) async {
    if (state.cancelSubscriptionStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.loading));
      await subscriptionRepository.cancelSubscription(reason: reason);
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.success));
    } catch (e) {
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.error));
      showErrorMessage(e.toString(), title: "Failed to cancel subscription");
    }
  }
}
