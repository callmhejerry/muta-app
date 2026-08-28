import 'package:muta_app/core/enums/state_status.dart';

import 'package:muta_app/user_app/features/subscription/data/models/verify_gift_dto.dart';

class ViewGiftCodeBlocState {
  final StateStatus stateStatus;
  final String? errorMessage;
  final VerifyGiftDto? data;

  // ViewGiftCodeBlocState({
  //   required this.data,
  //   required this.errorMessage,
  //   required this.stateStatus,
  // });

  ViewGiftCodeBlocState.initial()
    : stateStatus = .initial,
      data = null,
      errorMessage = null;

  ViewGiftCodeBlocState.success({required this.data})
    : stateStatus = .success,
      errorMessage = null;

  ViewGiftCodeBlocState.error({required this.errorMessage})
    : stateStatus = .error,
      data = null;
  ViewGiftCodeBlocState.loading({this.data})
    : stateStatus = .loading,
      errorMessage = null;
}
