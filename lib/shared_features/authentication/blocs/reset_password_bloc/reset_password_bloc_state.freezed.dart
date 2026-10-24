// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetPasswordBlocState {

 StateStatus get status; String? get errorMessage;
/// Create a copy of ResetPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordBlocStateCopyWith<ResetPasswordBlocState> get copyWith => _$ResetPasswordBlocStateCopyWithImpl<ResetPasswordBlocState>(this as ResetPasswordBlocState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResetPasswordBlocState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordBlocState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ResetPasswordBlocState;
  return Object.hash(runtimeType,_this.status,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ResetPasswordBlocState;
  return 'ResetPasswordBlocState(status: ${_this.status}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ResetPasswordBlocStateCopyWith<$Res>  {
  factory $ResetPasswordBlocStateCopyWith(ResetPasswordBlocState value, $Res Function(ResetPasswordBlocState) _then) = _$ResetPasswordBlocStateCopyWithImpl;
@useResult
$Res call({
 StateStatus status, String? errorMessage
});




}
/// @nodoc
class _$ResetPasswordBlocStateCopyWithImpl<$Res>
    implements $ResetPasswordBlocStateCopyWith<$Res> {
  _$ResetPasswordBlocStateCopyWithImpl(this._self, this._then);

  final ResetPasswordBlocState _self;
  final $Res Function(ResetPasswordBlocState) _then;

/// Create a copy of ResetPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,}) {
  return _then(ResetPasswordBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetPasswordBlocState].
extension ResetPasswordBlocStatePatterns on ResetPasswordBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordBlocState() when $default != null:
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
case _ResetPasswordBlocState() when $default != null:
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
case _ResetPasswordBlocState():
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
case _ResetPasswordBlocState() when $default != null:
return $default(_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ResetPasswordBlocState implements ResetPasswordBlocState {
  const _ResetPasswordBlocState({this.status = StateStatus.initial, this.errorMessage});
  

@override@JsonKey() final  StateStatus status;
@override final  String? errorMessage;

/// Create a copy of ResetPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordBlocStateCopyWith<_ResetPasswordBlocState> get copyWith => __$ResetPasswordBlocStateCopyWithImpl<_ResetPasswordBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,errorMessage);
}

@override
String toString() {
    return 'ResetPasswordBlocState(status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordBlocStateCopyWith<$Res> implements $ResetPasswordBlocStateCopyWith<$Res> {
  factory _$ResetPasswordBlocStateCopyWith(_ResetPasswordBlocState value, $Res Function(_ResetPasswordBlocState) _then) = __$ResetPasswordBlocStateCopyWithImpl;
@override @useResult
$Res call({
 StateStatus status, String? errorMessage
});




}
/// @nodoc
class __$ResetPasswordBlocStateCopyWithImpl<$Res>
    implements _$ResetPasswordBlocStateCopyWith<$Res> {
  __$ResetPasswordBlocStateCopyWithImpl(this._self, this._then);

  final _ResetPasswordBlocState _self;
  final $Res Function(_ResetPasswordBlocState) _then;

/// Create a copy of ResetPasswordBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,}) {
  return _then(_ResetPasswordBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StateStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
