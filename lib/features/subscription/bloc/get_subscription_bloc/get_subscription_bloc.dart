import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/subscription/bloc/get_subscription_bloc/get_subscription_state.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';

class GetSubscriptionBloc extends Cubit<GetSubscriptionState> {
  final ISubscriptionRepository subscriptionRepository;
  GetSubscriptionBloc({required this.subscriptionRepository})
    : super(
        GetSubscriptionState(
          error: null,
          errorMessage: null,
          stateStatus: StateStatus.initial,
          subscriptionPlanEntity: null,
        ),
      );

  Future<void> getSubscriptionPlan() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));

      final response = await subscriptionRepository.getSubscriptionPlans();

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          subscriptionPlanEntity: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          error: e,
          errorMessage: e.toString(),
          stateStatus: StateStatus.error,
        ),
      );
    }
  }
}
