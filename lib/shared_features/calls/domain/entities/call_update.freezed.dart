// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallUpdate {

 String get callId; CallStatus get callStatus;
/// Create a copy of CallUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallUpdateCopyWith<CallUpdate> get copyWith => _$CallUpdateCopyWithImpl<CallUpdate>(this as CallUpdate, _$identity);

  /// Serializes this CallUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallUpdate&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.callStatus, _this.callStatus) || other.callStatus == _this.callStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallUpdate;
  return Object.hash(runtimeType,_this.callId,_this.callStatus);
}

@override
String toString() {
  final _this = this as CallUpdate;
  return 'CallUpdate(callId: ${_this.callId}, callStatus: ${_this.callStatus})';
}


}

/// @nodoc
abstract mixin class $CallUpdateCopyWith<$Res>  {
  factory $CallUpdateCopyWith(CallUpdate value, $Res Function(CallUpdate) _then) = _$CallUpdateCopyWithImpl;
@useResult
$Res call({
 String callId, CallStatus callStatus
});




}
/// @nodoc
class _$CallUpdateCopyWithImpl<$Res>
    implements $CallUpdateCopyWith<$Res> {
  _$CallUpdateCopyWithImpl(this._self, this._then);

  final CallUpdate _self;
  final $Res Function(CallUpdate) _then;

/// Create a copy of CallUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? callId = null,Object? callStatus = null,}) {
  return _then(CallUpdate(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [CallUpdate].
extension CallUpdatePatterns on CallUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallUpdate value)  $default,){
final _that = this;
switch (_that) {
case _CallUpdate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _CallUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String callId,  CallStatus callStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallUpdate() when $default != null:
return $default(_that.callId,_that.callStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String callId,  CallStatus callStatus)  $default,) {final _that = this;
switch (_that) {
case _CallUpdate():
return $default(_that.callId,_that.callStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String callId,  CallStatus callStatus)?  $default,) {final _that = this;
switch (_that) {
case _CallUpdate() when $default != null:
return $default(_that.callId,_that.callStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallUpdate implements CallUpdate {
  const _CallUpdate({required this.callId, required this.callStatus});
  factory _CallUpdate.fromJson(Map<String, dynamic> json) => _$CallUpdateFromJson(json);

@override final  String callId;
@override final  CallStatus callStatus;

/// Create a copy of CallUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallUpdateCopyWith<_CallUpdate> get copyWith => __$CallUpdateCopyWithImpl<_CallUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallUpdate&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.callStatus, callStatus) || other.callStatus == callStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callId,callStatus);
}

@override
String toString() {
    return 'CallUpdate(callId: $callId, callStatus: $callStatus)';
}


}

/// @nodoc
abstract mixin class _$CallUpdateCopyWith<$Res> implements $CallUpdateCopyWith<$Res> {
  factory _$CallUpdateCopyWith(_CallUpdate value, $Res Function(_CallUpdate) _then) = __$CallUpdateCopyWithImpl;
@override @useResult
$Res call({
 String callId, CallStatus callStatus
});




}
/// @nodoc
class __$CallUpdateCopyWithImpl<$Res>
    implements _$CallUpdateCopyWith<$Res> {
  __$CallUpdateCopyWithImpl(this._self, this._then);

  final _CallUpdate _self;
  final $Res Function(_CallUpdate) _then;

/// Create a copy of CallUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? callId = null,Object? callStatus = null,}) {
  return _then(_CallUpdate(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,
  ));
}


}

// dart format on
