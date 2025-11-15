import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';

import 'manage_subscription_bloc_state.dart';

class ManageSubcriptionBloc extends Cubit<ManageSubscriptionBlocState>
    with HydratedMixin {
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
      ) {
    hydrate();
  }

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

  Future<void> cancelSubscription({required String reason}) async {
    if (state.cancelSubscriptionStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.loading));
      await subscriptionRepository.cancelSubscription(reason: reason);
      final response = await subscriptionRepository.getActiveSubscription();
      emit(
        state.copyWith(
          cancelSubscriptionStatus: StateStatus.success,
          activeSubscriptionPlanEntity: response,
        ),
      );
    } catch (e, stackTrace) {
      emit(state.copyWith(cancelSubscriptionStatus: StateStatus.error));
      showErrorMessage(e.toString(), title: "Failed to cancel subscription", error: e, stackTrace: stackTrace);
    }
  }

  @override
  String get storagePrefix => 'manage-subscription-bloc-state';

  @override
  ManageSubscriptionBlocState? fromJson(Map<String, dynamic> json) {
    if (json['activeSubscription'] != null) {
      return ManageSubscriptionBlocState(
        stateStatus: StateStatus.success,
        cancelSubscriptionStatus: StateStatus.initial,
        activeSubscriptionPlanEntity: ActiveSubscriptoinPlanEntity.fromJson(
          json['activeSubscription'],
        ),
        error: null,
        errorMessage: null,
      );
    }

    return null;
  }

  @override
  Map<String, dynamic>? toJson(ManageSubscriptionBlocState state) {
    return {'activeSubscription': state.activeSubscriptionPlanEntity?.toJson()};
  }
}
