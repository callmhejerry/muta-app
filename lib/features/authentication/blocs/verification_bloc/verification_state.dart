import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/state_status.dart';

part 'verification_state.freezed.dart';

@freezed
abstract class VerificationState with _$VerificationState {
  const factory VerificationState({
    @Default(StateStatus.initial) StateStatus status,
    String? errorMessage,
  }) = _VerificationState;
}
