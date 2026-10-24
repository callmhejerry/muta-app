// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginBlocState {

 StateStatus get status; String? get errorMessage; String? get method;
/// Create a copy of LoginBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginBlocStateCopyWith<LoginBlocState> get copyWith => _$LoginBlocStateCopyWithImpl<LoginBlocState>(this as LoginBlocState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoginBlocState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginBlocState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.method, _this.method) || other.method == _this.method));
}


@override
int get hashCode {
  final _this = this as LoginBlocState;
  return Object.hash(runtimeType,_this.status,_this.errorMessage,_this.method);
}

@override
String toString() {
  final _this = this as LoginBlocState;
  return 'LoginBlocState(status: ${_this.status}, errorMessage: ${_this.errorMessage}, method: ${_this.method})';
}


}

/// @nodoc
abstract mixin class $LoginBlocStateCopyWith<$Res>  {
  factory $LoginBlocStateCopyWith(LoginBlocState value, $Res Function(LoginBlocState) _then) = _$LoginBlocStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, String? errorMessage, String? method
});




}
/// @nodoc
class _$LoginBlocStateCopyWithImpl<$Res>
    implements $LoginBlocStateCopyWith<$Res> {
  _$LoginBlocStateCopyWithImpl(this._self, this._then);

  final LoginBlocState _self;
  final $Res Function(LoginBlocState) _then;

/// Create a copy of LoginBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? method = freezed,}) {
  return _then(LoginBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginBlocState].
extension LoginBlocStatePatterns on LoginBlocState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginBlocState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginBlocState value)  $default,){
final _that = this;
switch (_that) {
case _LoginBlocState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _LoginBlocState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StateStatus status,  String? errorMessage,  String? method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginBlocState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.method);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StateStatus status,  String? errorMessage,  String? method)  $default,) {final _that = this;
switch (_that) {
case _LoginBlocState():
return $default(_that.status,_that.errorMessage,_that.method);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StateStatus status,  String? errorMessage,  String? method)?  $default,) {final _that = this;
switch (_that) {
case _LoginBlocState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.method);case _:
  return null;

}
}

}

/// @nodoc


class _LoginBlocState implements LoginBlocState {
  const _LoginBlocState({this.status = StateStatus.initial, this.errorMessage, this.method});
  

@override@JsonKey() final  StateStatus status;
@override final  String? errorMessage;
@override final  String? method;

/// Create a copy of LoginBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginBlocStateCopyWith<_LoginBlocState> get copyWith => __$LoginBlocStateCopyWithImpl<_LoginBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,errorMessage,method);
}

@override
String toString() {
    return 'LoginBlocState(status: $status, errorMessage: $errorMessage, method: $method)';
}


}

/// @nodoc
abstract mixin class _$LoginBlocStateCopyWith<$Res> implements $LoginBlocStateCopyWith<$Res> {
  factory _$LoginBlocStateCopyWith(_LoginBlocState value, $Res Function(_LoginBlocState) _then) = __$LoginBlocStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, String? errorMessage, String? method
});




}
/// @nodoc
class __$LoginBlocStateCopyWithImpl<$Res>
    implements _$LoginBlocStateCopyWith<$Res> {
  __$LoginBlocStateCopyWithImpl(this._self, this._then);

  final _LoginBlocState _self;
  final $Res Function(_LoginBlocState) _then;

/// Create a copy of LoginBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? method = freezed,}) {
  return _then(_LoginBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
