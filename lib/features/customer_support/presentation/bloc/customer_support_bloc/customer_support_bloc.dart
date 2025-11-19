import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/enums/state_status.dart';
import '../../../domain/customer_support_repository.dart';
import 'customer_support_state.dart';

class CustomerSupportBloc extends Cubit<CustomerSupportState> {
  final CustomerSupportRepository repository;
  CustomerSupportBloc({required this.repository})
    : super(CustomerSupportState());

  Future<void> loadCustomerSupportInfo() async {
    if (state.customerSupportModel != null) {
      emit(state.copyWith(stateStatus: StateStatus.loading));
    }
    try {
      final customerSupportModel = await repository.getCustomerSupportInfo();
      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          customerSupportModel: customerSupportModel,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
