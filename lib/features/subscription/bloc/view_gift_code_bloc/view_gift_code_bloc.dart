import 'package:bloc/bloc.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';

import 'view_gift_code_bloc_state.dart';

class ViewGiftCodeBloc extends Cubit<ViewGiftCodeBlocState> {
  final ISubscriptionRepository subscriptionRepository;

  ViewGiftCodeBloc({required this.subscriptionRepository})
    : super(ViewGiftCodeBlocState.initial());

  Future<void> verifyGiftPayment({required String paystackReference}) async {
    if (state.stateStatus == .loading) return;
    try {
      emit(ViewGiftCodeBlocState.loading());
      final response = await subscriptionRepository.verifyGiftPayment(
        paystackReference: paystackReference,
      );
      emit(ViewGiftCodeBlocState.success(data: response));
    } catch (e, s) {
      showErrorMessage(
        'Failed to verify gift payment',
        stackTrace: s,
        error: e,
      );
      emit(ViewGiftCodeBlocState.error(errorMessage: e.toString()));
    }
  }
}
