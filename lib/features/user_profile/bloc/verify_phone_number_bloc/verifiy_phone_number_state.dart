import 'package:muta_app/core/enums/state_status.dart';

class VerifiyPhoneNumberBlocState {
  final StateStatus sendVerificationCode;
  final StateStatus verifyPhoneNumber;

  VerifiyPhoneNumberBlocState({
    required this.sendVerificationCode,
    required this.verifyPhoneNumber,
  });

  VerifiyPhoneNumberBlocState copyWith({
    StateStatus? sendVerificationCode,
    StateStatus? verifyPhoneNumber,
  }) {
    return VerifiyPhoneNumberBlocState(
      sendVerificationCode: sendVerificationCode ?? this.sendVerificationCode,
      verifyPhoneNumber: verifyPhoneNumber ?? this.verifyPhoneNumber,
    );
  }
}
