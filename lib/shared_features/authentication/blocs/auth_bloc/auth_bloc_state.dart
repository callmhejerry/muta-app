import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/auth_state.dart';

part 'auth_bloc_state.freezed.dart';

@freezed
abstract class AuthBlocState with _$AuthBlocState {
  const factory AuthBlocState({
    @Default(AuthState.unknown) AuthState authState,
    String? token,
    String? deepLink,
    @Default(false) bool hasProcessedDeepLink,
  }) = _AuthBlocState;
}
