import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

import 'verifiy_phone_number_state.dart';

class VerifyPhoneNumberBloc extends Cubit<VerifiyPhoneNumberBlocState> {
  final IUserRepository userRepository;

  VerifyPhoneNumberBloc({required this.userRepository})
    : super(
        VerifiyPhoneNumberBlocState(
          sendVerificationCode: StateStatus.initial,
          verifyPhoneNumber: StateStatus.initial,
        ),
      );

  Future<void> requestVerificationCode({required String phoneNumber}) async {
    if (state.sendVerificationCode == StateStatus.loading) return;
    try {
      emit(state.copyWith(sendVerificationCode: StateStatus.loading));
      await userRepository.sendPhoneNumberVerificationCode(
        phoneNumber: phoneNumber,
      );
      showSuccessMessage("Code sent");
      emit(state.copyWith(sendVerificationCode: StateStatus.success));
    } catch (e, stackTrace) {
      emit(state.copyWith(sendVerificationCode: StateStatus.error));
      showErrorMessage(
        e.toString(),
        title: "Failed to send verification code",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> verifyPhoneNumber({
    required String otp,
    required String phoneNumber,
  }) async {
    if (state.verifyPhoneNumber == StateStatus.loading) return;
    try {
      emit(state.copyWith(verifyPhoneNumber: StateStatus.loading));
      await userRepository.updatePhoneNumber(
        phoneNumber: phoneNumber,
        otp: otp,
      );
      emit(state.copyWith(verifyPhoneNumber: StateStatus.success));
      showSuccessMessage("Phone Number Added");
    } catch (e, stackTrace) {
      emit(state.copyWith(verifyPhoneNumber: StateStatus.error));
      showErrorMessage(
        e.toString(),
        title: "Failed to verify phone number",
        error: e,
        stackTrace: stackTrace,
      );
    }
  }
}
