import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/state_status.dart';

part 'login_bloc_state.freezed.dart';

@freezed
abstract class LoginBlocState with _$LoginBlocState {
  const factory LoginBlocState({
    @Default(StateStatus.initial) StateStatus status,
    String? errorMessage,
    String? method,
  }) = _LoginBlocState;
}
