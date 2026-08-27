import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/features/user_profile/domain/repositories/user_repository.dart';

import 'manage_subscription_bloc_state.dart';

class ManageSubcriptionBloc extends Cubit<ManageSubscriptionBlocState> {
  ISubscriptionRepository subscriptionRepository;
  IUserRepository userRepository;
  ManageSubcriptionBloc({
    required this.subscriptionRepository,
    required this.userRepository,
  }) : super(
         ManageSubscriptionBlocState(
           activeSubscriptionPlanEntity: null,
           stateStatus: StateStatus.initial,
           cancelSubscriptionStatus: StateStatus.initial,
           error: null,
           errorMessage: null,
           getSubscriptionStatsStatus: .initial,
           subscriptionStatResponseModel: null,
           subscriptionStatsErrorMessage: null,
         ),
       );

  Future<void> getSubscriptionStats() async {
    if (state.getSubscriptionStatsStatus == .loading) return;
    try {
      emit(state.copyWith(getSubscriptionStatsStatus: .loading));
      final response = await subscriptionRepository.getSubscriptionStats();
      if (!isClosed) {
        emit(
          state.copyWith(
            getSubscriptionStatsStatus: .success,
            subscriptionStatResponseModel: response,
          ),
        );
      }
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          getSubscriptionStatsStatus: .error,
          subscriptionStatsErrorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> getSubscriptionStatus() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final response = await subscriptionRepository.getActiveSubscription();
      if (isClosed) return;
      emit(
        state.copyWith(
          activeSubscriptionPlanEntity: response,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          error: e,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> cancelSubscription({required String reason}) async {
    if (state.cancelSubscriptionStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.loading));
      await subscriptionRepository.cancelSubscription(reason: reason);
      final response = await subscriptionRepository.getActiveSubscription();
      if (!isClosed) {
        emit(
          state.copyWith(
            cancelSubscriptionStatus: StateStatus.success,
            activeSubscriptionPlanEntity: response,
          ),
        );
      }
    } catch (e, stackTrace) {
      if (isClosed) return;
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.error));
      showErrorMessage(
        e.toString(),
        title: "Failed to cancel subscription",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  // @override
  // String get storagePrefix =>
  //     'manage-subscription-bloc-state-${userRepository.user?.id}';

  // @override
  // ManageSubscriptionBlocState? fromJson(Map<String, dynamic> json) {
  //   if (json['activeSubscription'] != null) {
  //     return ManageSubscriptionBlocState(
  //       stateStatus: StateStatus.success,
  //       cancelSubscriptionStatus: StateStatus.initial,
  //       activeSubscriptionPlanEntity: ActiveSubscriptoinPlanEntity.fromJson(
  //         json['activeSubscription'],
  //       ),
  //       error: null,
  //       errorMessage: null,
  //     );
  //   }

  //   return null;
  // }

  // @override
  // Map<String, dynamic>? toJson(ManageSubscriptionBlocState state) {
  //   return {'activeSubscription': state.activeSubscriptionPlanEntity?.toJson()};
  // }
}
