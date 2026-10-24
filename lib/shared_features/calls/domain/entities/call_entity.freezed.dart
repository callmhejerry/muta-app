// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallEntity {

 String get callId; String get channelId; String? get token; int? get agoraUid; CallUserEntity get callInitiator; CallUserEntity get callRecipient; CallType get callType; CallStatus get callStatus;
/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEntityCopyWith<CallEntity> get copyWith => _$CallEntityCopyWithImpl<CallEntity>(this as CallEntity, _$identity);

  /// Serializes this CallEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CallEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEntity&&(identical(other.callId, _this.callId) || other.callId == _this.callId)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.agoraUid, _this.agoraUid) || other.agoraUid == _this.agoraUid)&&(identical(other.callInitiator, _this.callInitiator) || other.callInitiator == _this.callInitiator)&&(identical(other.callRecipient, _this.callRecipient) || other.callRecipient == _this.callRecipient)&&(identical(other.callType, _this.callType) || other.callType == _this.callType)&&(identical(other.callStatus, _this.callStatus) || other.callStatus == _this.callStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CallEntity;
  return Object.hash(runtimeType,_this.callId,_this.channelId,_this.token,_this.agoraUid,_this.callInitiator,_this.callRecipient,_this.callType,_this.callStatus);
}

@override
String toString() {
  final _this = this as CallEntity;
  return 'CallEntity(callId: ${_this.callId}, channelId: ${_this.channelId}, token: ${_this.token}, agoraUid: ${_this.agoraUid}, callInitiator: ${_this.callInitiator}, callRecipient: ${_this.callRecipient}, callType: ${_this.callType}, callStatus: ${_this.callStatus})';
}


}

/// @nodoc
abstract mixin class $CallEntityCopyWith<$Res>  {
  factory $CallEntityCopyWith(CallEntity value, $Res Function(CallEntity) _then) = _$CallEntityCopyWithImpl;
@useResult
$Res call({
 String callId, String channelId, String? token, int? agoraUid, CallUserEntity callInitiator, CallUserEntity callRecipient, CallType callType, CallStatus callStatus
});


$CallUserEntityCopyWith<$Res> get callInitiator;$CallUserEntityCopyWith<$Res> get callRecipient;

}
/// @nodoc
class _$CallEntityCopyWithImpl<$Res>
    implements $CallEntityCopyWith<$Res> {
  _$CallEntityCopyWithImpl(this._self, this._then);

  final CallEntity _self;
  final $Res Function(CallEntity) _then;

/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? callId = null,Object? channelId = null,Object? token = freezed,Object? agoraUid = freezed,Object? callInitiator = null,Object? callRecipient = null,Object? callType = null,Object? callStatus = null,}) {
  return _then(CallEntity(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,agoraUid: freezed == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as int?,callInitiator: null == callInitiator ? _self.callInitiator : callInitiator // ignore: cast_nullable_to_non_nullable
as CallUserEntity,callRecipient: null == callRecipient ? _self.callRecipient : callRecipient // ignore: cast_nullable_to_non_nullable
as CallUserEntity,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as CallType,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,
  ));
}
/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get callInitiator {
  
  return $CallUserEntityCopyWith<$Res>(_self.callInitiator, (value) {
    return _then(_self.copyWith(callInitiator: value));
  });
}/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get callRecipient {
  
  return $CallUserEntityCopyWith<$Res>(_self.callRecipient, (value) {
    return _then(_self.copyWith(callRecipient: value));
  });
}
}


/// Adds pattern-matching-related methods to [CallEntity].
extension CallEntityPatterns on CallEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallEntity value)  $default,){
final _that = this;
switch (_that) {
case _CallEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CallEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String callId,  String channelId,  String? token,  int? agoraUid,  CallUserEntity callInitiator,  CallUserEntity callRecipient,  CallType callType,  CallStatus callStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallEntity() when $default != null:
return $default(_that.callId,_that.channelId,_that.token,_that.agoraUid,_that.callInitiator,_that.callRecipient,_that.callType,_that.callStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String callId,  String channelId,  String? token,  int? agoraUid,  CallUserEntity callInitiator,  CallUserEntity callRecipient,  CallType callType,  CallStatus callStatus)  $default,) {final _that = this;
switch (_that) {
case _CallEntity():
return $default(_that.callId,_that.channelId,_that.token,_that.agoraUid,_that.callInitiator,_that.callRecipient,_that.callType,_that.callStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String callId,  String channelId,  String? token,  int? agoraUid,  CallUserEntity callInitiator,  CallUserEntity callRecipient,  CallType callType,  CallStatus callStatus)?  $default,) {final _that = this;
switch (_that) {
case _CallEntity() when $default != null:
return $default(_that.callId,_that.channelId,_that.token,_that.agoraUid,_that.callInitiator,_that.callRecipient,_that.callType,_that.callStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CallEntity implements CallEntity {
  const _CallEntity({required this.callId, required this.channelId, this.token, this.agoraUid, required this.callInitiator, required this.callRecipient, required this.callType, required this.callStatus});
  factory _CallEntity.fromJson(Map<String, dynamic> json) => _$CallEntityFromJson(json);

@override final  String callId;
@override final  String channelId;
@override final  String? token;
@override final  int? agoraUid;
@override final  CallUserEntity callInitiator;
@override final  CallUserEntity callRecipient;
@override final  CallType callType;
@override final  CallStatus callStatus;

/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallEntityCopyWith<_CallEntity> get copyWith => __$CallEntityCopyWithImpl<_CallEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CallEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallEntity&&(identical(other.callId, callId) || other.callId == callId)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.token, token) || other.token == token)&&(identical(other.agoraUid, agoraUid) || other.agoraUid == agoraUid)&&(identical(other.callInitiator, callInitiator) || other.callInitiator == callInitiator)&&(identical(other.callRecipient, callRecipient) || other.callRecipient == callRecipient)&&(identical(other.callType, callType) || other.callType == callType)&&(identical(other.callStatus, callStatus) || other.callStatus == callStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,callId,channelId,token,agoraUid,callInitiator,callRecipient,callType,callStatus);
}

@override
String toString() {
    return 'CallEntity(callId: $callId, channelId: $channelId, token: $token, agoraUid: $agoraUid, callInitiator: $callInitiator, callRecipient: $callRecipient, callType: $callType, callStatus: $callStatus)';
}


}

/// @nodoc
abstract mixin class _$CallEntityCopyWith<$Res> implements $CallEntityCopyWith<$Res> {
  factory _$CallEntityCopyWith(_CallEntity value, $Res Function(_CallEntity) _then) = __$CallEntityCopyWithImpl;
@override @useResult
$Res call({
 String callId, String channelId, String? token, int? agoraUid, CallUserEntity callInitiator, CallUserEntity callRecipient, CallType callType, CallStatus callStatus
});


@override $CallUserEntityCopyWith<$Res> get callInitiator;@override $CallUserEntityCopyWith<$Res> get callRecipient;

}
/// @nodoc
class __$CallEntityCopyWithImpl<$Res>
    implements _$CallEntityCopyWith<$Res> {
  __$CallEntityCopyWithImpl(this._self, this._then);

  final _CallEntity _self;
  final $Res Function(_CallEntity) _then;

/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? callId = null,Object? channelId = null,Object? token = freezed,Object? agoraUid = freezed,Object? callInitiator = null,Object? callRecipient = null,Object? callType = null,Object? callStatus = null,}) {
  return _then(_CallEntity(
callId: null == callId ? _self.callId : callId // ignore: cast_nullable_to_non_nullable
as String,channelId: null == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,agoraUid: freezed == agoraUid ? _self.agoraUid : agoraUid // ignore: cast_nullable_to_non_nullable
as int?,callInitiator: null == callInitiator ? _self.callInitiator : callInitiator // ignore: cast_nullable_to_non_nullable
as CallUserEntity,callRecipient: null == callRecipient ? _self.callRecipient : callRecipient // ignore: cast_nullable_to_non_nullable
as CallUserEntity,callType: null == callType ? _self.callType : callType // ignore: cast_nullable_to_non_nullable
as CallType,callStatus: null == callStatus ? _self.callStatus : callStatus // ignore: cast_nullable_to_non_nullable
as CallStatus,
  ));
}

/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get callInitiator {
  
  return $CallUserEntityCopyWith<$Res>(_self.callInitiator, (value) {
    return _then(_self.copyWith(callInitiator: value));
  });
}/// Create a copy of CallEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CallUserEntityCopyWith<$Res> get callRecipient {
  
  return $CallUserEntityCopyWith<$Res>(_self.callRecipient, (value) {
    return _then(_self.copyWith(callRecipient: value));
  });
}
}

// dart format on
