// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthBlocState {

 AuthState get authState; String? get token; String? get deepLink; bool get hasProcessedDeepLink;
/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthBlocStateCopyWith<AuthBlocState> get copyWith => _$AuthBlocStateCopyWithImpl<AuthBlocState>(this as AuthBlocState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthBlocState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthBlocState&&(identical(other.authState, _this.authState) || other.authState == _this.authState)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.deepLink, _this.deepLink) || other.deepLink == _this.deepLink)&&(identical(other.hasProcessedDeepLink, _this.hasProcessedDeepLink) || other.hasProcessedDeepLink == _this.hasProcessedDeepLink));
}


@override
int get hashCode {
  final _this = this as AuthBlocState;
  return Object.hash(runtimeType,_this.authState,_this.token,_this.deepLink,_this.hasProcessedDeepLink);
}

@override
String toString() {
  final _this = this as AuthBlocState;
  return 'AuthBlocState(authState: ${_this.authState}, token: ${_this.token}, deepLink: ${_this.deepLink}, hasProcessedDeepLink: ${_this.hasProcessedDeepLink})';
}


}

/// @nodoc
abstract mixin class $AuthBlocStateCopyWith<$Res>  {
  factory $AuthBlocStateCopyWith(AuthBlocState value, $Res Function(AuthBlocState) _then) = _$AuthBlocStateCopyWithImpl;
@useResult
$Res call({
 AuthState authState, String? token, String? deepLink, bool hasProcessedDeepLink
});




}
/// @nodoc
class _$AuthBlocStateCopyWithImpl<$Res>
    implements $AuthBlocStateCopyWith<$Res> {
  _$AuthBlocStateCopyWithImpl(this._self, this._then);

  final AuthBlocState _self;
  final $Res Function(AuthBlocState) _then;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authState = null,Object? token = freezed,Object? deepLink = freezed,Object? hasProcessedDeepLink = null,}) {
  return _then(AuthBlocState(
authState: null == authState ? _self.authState : authState // ignore: cast_nullable_to_non_nullable
as AuthState,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,hasProcessedDeepLink: null == hasProcessedDeepLink ? _self.hasProcessedDeepLink : hasProcessedDeepLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthBlocState].
extension AuthBlocStatePatterns on AuthBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AuthBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthState authState,  String? token,  String? deepLink,  bool hasProcessedDeepLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that.authState,_that.token,_that.deepLink,_that.hasProcessedDeepLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthState authState,  String? token,  String? deepLink,  bool hasProcessedDeepLink)  $default,) {final _that = this;
switch (_that) {
case _AuthBlocState():
return $default(_that.authState,_that.token,_that.deepLink,_that.hasProcessedDeepLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthState authState,  String? token,  String? deepLink,  bool hasProcessedDeepLink)?  $default,) {final _that = this;
switch (_that) {
case _AuthBlocState() when $default != null:
return $default(_that.authState,_that.token,_that.deepLink,_that.hasProcessedDeepLink);case _:
  return null;

}
}

}

/// @nodoc


class _AuthBlocState implements AuthBlocState {
  const _AuthBlocState({this.authState = AuthState.unknown, this.token, this.deepLink, this.hasProcessedDeepLink = false});
  

@override@JsonKey() final  AuthState authState;
@override final  String? token;
@override final  String? deepLink;
@override@JsonKey() final  bool hasProcessedDeepLink;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthBlocStateCopyWith<_AuthBlocState> get copyWith => __$AuthBlocStateCopyWithImpl<_AuthBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthBlocState&&(identical(other.authState, authState) || other.authState == authState)&&(identical(other.token, token) || other.token == token)&&(identical(other.deepLink, deepLink) || other.deepLink == deepLink)&&(identical(other.hasProcessedDeepLink, hasProcessedDeepLink) || other.hasProcessedDeepLink == hasProcessedDeepLink));
}


@override
int get hashCode {
    return Object.hash(runtimeType,authState,token,deepLink,hasProcessedDeepLink);
}

@override
String toString() {
    return 'AuthBlocState(authState: $authState, token: $token, deepLink: $deepLink, hasProcessedDeepLink: $hasProcessedDeepLink)';
}


}

/// @nodoc
abstract mixin class _$AuthBlocStateCopyWith<$Res> implements $AuthBlocStateCopyWith<$Res> {
  factory _$AuthBlocStateCopyWith(_AuthBlocState value, $Res Function(_AuthBlocState) _then) = __$AuthBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AuthState authState, String? token, String? deepLink, bool hasProcessedDeepLink
});




}
/// @nodoc
class __$AuthBlocStateCopyWithImpl<$Res>
    implements _$AuthBlocStateCopyWith<$Res> {
  __$AuthBlocStateCopyWithImpl(this._self, this._then);

  final _AuthBlocState _self;
  final $Res Function(_AuthBlocState) _then;

/// Create a copy of AuthBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authState = null,Object? token = freezed,Object? deepLink = freezed,Object? hasProcessedDeepLink = null,}) {
  return _then(_AuthBlocState(
authState: null == authState ? _self.authState : authState // ignore: cast_nullable_to_non_nullable
as AuthState,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,deepLink: freezed == deepLink ? _self.deepLink : deepLink // ignore: cast_nullable_to_non_nullable
as String?,hasProcessedDeepLink: null == hasProcessedDeepLink ? _self.hasProcessedDeepLink : hasProcessedDeepLink // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
