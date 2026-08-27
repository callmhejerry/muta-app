import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/state_status.dart';

part 'reset_password_bloc_state.freezed.dart';

@freezed
abstract class ResetPasswordBlocState with _$ResetPasswordBlocState {
  const factory ResetPasswordBlocState({
    @Default(StateStatus.initial) StateStatus status,
    String? errorMessage,
  }) = _ResetPasswordBlocState;
}
