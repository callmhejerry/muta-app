import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/state_status.dart';

part 'create_account_state.freezed.dart';

@freezed
abstract class CreateAccountState with _$CreateAccountState {
  const factory CreateAccountState({
    @Default(StateStatus.initial) StateStatus status,
    String? errorMessage,
    String? method,
  }) = _CreateAccountState;
}
