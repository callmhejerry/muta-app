// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forgot_password_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForgotPasswordBlocState {

 StateStatus get status; String? get errorMessage;
/// Create a copy of ForgotPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordBlocStateCopyWith<ForgotPasswordBlocState> get copyWith => _$ForgotPasswordBlocStateCopyWithImpl<ForgotPasswordBlocState>(this as ForgotPasswordBlocState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ForgotPasswordBlocState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordBlocState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ForgotPasswordBlocState;
  return Object.hash(runtimeType,_this.status,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ForgotPasswordBlocState;
  return 'ForgotPasswordBlocState(status: ${_this.status}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordBlocStateCopyWith<$Res>  {
  factory $ForgotPasswordBlocStateCopyWith(ForgotPasswordBlocState value, $Res Function(ForgotPasswordBlocState) _then) = _$ForgotPasswordBlocStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, String? errorMessage
});




}
/// @nodoc
class _$ForgotPasswordBlocStateCopyWithImpl<$Res>
    implements $ForgotPasswordBlocStateCopyWith<$Res> {
  _$ForgotPasswordBlocStateCopyWithImpl(this._self, this._then);

  final ForgotPasswordBlocState _self;
  final $Res Function(ForgotPasswordBlocState) _then;

/// Create a copy of ForgotPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,}) {
  return _then(ForgotPasswordBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ForgotPasswordBlocState].
extension ForgotPasswordBlocStatePatterns on ForgotPasswordBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForgotPasswordBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForgotPasswordBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForgotPasswordBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForgotPasswordBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StateStatus status,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForgotPasswordBlocState() when $default != null:
return $default(_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StateStatus status,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordBlocState():
return $default(_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StateStatus status,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordBlocState() when $default != null:
return $default(_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ForgotPasswordBlocState implements ForgotPasswordBlocState {
  const _ForgotPasswordBlocState({this.status = StateStatus.initial, this.errorMessage});
  

@override@JsonKey() final  StateStatus status;
@override final  String? errorMessage;

/// Create a copy of ForgotPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgotPasswordBlocStateCopyWith<_ForgotPasswordBlocState> get copyWith => __$ForgotPasswordBlocStateCopyWithImpl<_ForgotPasswordBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgotPasswordBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,errorMessage);
}

@override
String toString() {
    return 'ForgotPasswordBlocState(status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ForgotPasswordBlocStateCopyWith<$Res> implements $ForgotPasswordBlocStateCopyWith<$Res> {
  factory _$ForgotPasswordBlocStateCopyWith(_ForgotPasswordBlocState value, $Res Function(_ForgotPasswordBlocState) _then) = __$ForgotPasswordBlocStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, String? errorMessage
});




}
/// @nodoc
class __$ForgotPasswordBlocStateCopyWithImpl<$Res>
    implements _$ForgotPasswordBlocStateCopyWith<$Res> {
  __$ForgotPasswordBlocStateCopyWithImpl(this._self, this._then);

  final _ForgotPasswordBlocState _self;
  final $Res Function(_ForgotPasswordBlocState) _then;

/// Create a copy of ForgotPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,}) {
  return _then(_ForgotPasswordBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
